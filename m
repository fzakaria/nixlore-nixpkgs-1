From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation/feature: How to configure GNOME Remote Desktop
Date: Fri, 08 May 2026 11:03:36 +0000
Message-ID: <266774.c4405906495@nixpkgs.nixlore.dev>
In-Reply-To: <266774@nixpkgs.nixlore.dev>
References: <266774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266774#issuecomment-4405906495
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@llyama Thanks a lot for your work!

> `grdctl rdp set-credentials ${cfg.headless.username} $RDP_PASS`

I fear this might/could cause the password to:
- end up being visible in the process table
- and up being logged in the service's journal

But I can't think of a proper fix to this issue right now - I'm not sure whether [`ProtectProc=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectProc=) might be helpful here?

> The password file should be readable by gnome-remote-desktop.

You could use [systemd-credentials](https://systemd.io/CREDENTIALS/) to pass `passwordFile` to the unit, then systemd will make the secret accessible within the unit under a fixed path (`$CREDENTIALS_DIRECTORY/your-secret-name`) and the file in your filesystem can be equipped with minimal permissions.
