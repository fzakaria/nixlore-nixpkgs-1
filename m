From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Tue, 16 Dec 2025 22:18:56 +0000
Message-ID: <371556.c3662659268@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3662659268
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I have played around with it and it's still kinda messy. This program is basically parsing CLI output everywhere. Thus it is a pain in the ass to have it work. Here is what I found:

`wifiman-desktop` itself is fine, what described below is `wifiman-desktopd`

1. the program will always resolve real link of itself and dump stuff in the directory. I am forced to use `cp` to move the binary somewhere else. Also this behavior render the wrapper unusable because the wrapped location is in store. I don't want to patch `/proc/self/exe`
2. Either the `wg` comes with the deb is special, or this program currently won't work if you have any existing wireguard interface. Cause it will directly take interface names into cli, but `wg show` does not support multi interfaces.
3. The packed `wg` and `wg-quick` will report format error. Maybe I am missing some patches. 
4. The program will complain about `sh` even though it is exists in Path, see above. 
5. If the program detects the log file is writable it will not output to stdout. 
6. The icon of the device is still missing, haven't investigate why.
7. `root` user is necessary for it to run `wg-quick` and create interface on the fly. Also, it will try to write wireguard config in the same configuration temporary, and if it doesn't have the permission it will crash.

The best bet here is maybe just do `steam-run`. 

N.B. I am curious how macOS/Windows client behave since they in theory share the same codebase. It parses `arp`, `iw` output with `awk`, which `iw` already claimed do not do that. Also creating tunnel with `wg-quick` and `wireguard-go` is not used seems to be sus.
