From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use dbus broker per default
Date: Sun, 18 Jan 2026 20:38:08 +0000
Message-ID: <299476.c3765721068@nixpkgs.nixlore.dev>
In-Reply-To: <299476@nixpkgs.nixlore.dev>
References: <299476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299476#issuecomment-3765721068
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/297756 indeed we should switch to dbus-broker.

However I noticed that `nixos-rebuild switch`'ing  to  `implementation = broker`  just hangs forever  because  of:

dbus-broker.service does not have a `ExecReload` instead it is of `Type=notify-reload`. So if we're doing the daemon-reload before reloading it means we're sending SIGHUP to the old dbus.service and systemd waits for it to send back `sd_notify(READY=1)` which it never does. Thus hangs forever


@flokli 's remark about dbus-broker not going through NSCD thus never picking up new systemd is valid but it was the case with old dbus as well

https://github.com/NixOS/nixpkgs/issues/297756#issuecomment-2082402329


Once https://github.com/NixOS/nixpkgs/pull/477800 lands we can make the switch
