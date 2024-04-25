From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: no root for wpa-supplicant
Date: Thu, 25 Apr 2024 14:37:57 +0000
Message-ID: <305722.c2077367491@nixpkgs.nixlore.dev>
In-Reply-To: <305722@nixpkgs.nixlore.dev>
References: <305722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305722#issuecomment-2077367491
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked more into this. First, a bit of background on Unix domain datagram sockets.

wpa_cli and wpa_supplicant use Unix domain SOCK_DGRAM sockets for their query-response type control interface. (Perhaps they use SOCK_DGRAM rather than SOCK_STREAM to benefit from SOCK_DGRAM's perserving message boundaries, making it easy to write a simple query-response protocol.)

Per https://man7.org/linux/man-pages/man7/unix.7.html , wpa_cli must bind its socket to a filepath to receive replies. wpa_cli does that, binding to `/tmp/wpa_ctrl-$PID-$COUNTER`.

Per "Pathname socket ownership and permissions" of that man page, this socket must be writable by wpa_supplicant. wpa_cli doesn't change ownership of the socket it creates, so in this case, the socket is owned by root:root, and not writably by others, resulting in wpa_supplicant (running as use wpa-supplicant) being unable to send replies to wpa_cli.

> I'm not sure what the expected working behaviour is here, to have wpa_cli work with an unprivileged wpa_supplicant.

AFAICT, wpa_cli isn't currently designed to work with an unprivileged wpa_supplicant (unless wpa_cli and wpa_supplicant run as the same user, as this PR's tests do). wpa_cli uses wpa_ctrl.c, which only does the necessary fchmod/lchown when #ifdef ANDROID: https://w1.fi/cgit/hostap/tree/src/common/wpa_ctrl.c?id=1dda619ed291edddf979d4513ddc59abf0a30c9e#n94 . I guess Android runs unprivileged wpa_supplicant , but doesn't use wpa_cli.

To ensure users of wpa_cli are able to interact with unprivileged wpa_supplicant, I think wpa_cli would have to be changed to fchmod/lchown to g+rw and group wpa-supplicant. That'd require some upstream changes.

Where does that leave us?

Well I'm not sure of the full implications of only allowing execution of wpa_cli via `sudo -u wpa-supplicant`, esp. wrt NetworkManager.

I'll try to find some time to get this fixed upstream.

References:
* More details on Unix domain datagram sockets
    * https://stackoverflow.com/questions/3324619/unix-domain-socket-using-datagram-communication-between-one-server-process-and
    * Steven's "Unix Network Programming", 3rd edition, section 15.4.
    * "The Linux Programming Interface" chapter 57", section "UNIX Domain Socket Permissions".
