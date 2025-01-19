From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom: not notifying with enableNotifications
Date: Sun, 19 Jan 2025 06:09:37 +0000
Message-ID: <374959.c2600721208@nixpkgs.nixlore.dev>
In-Reply-To: <374959@nixpkgs.nixlore.dev>
References: <374959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374959#issuecomment-2600721208
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The earlyoom module automatically enables `services.systembus-notify`.

https://github.com/NixOS/nixpkgs/blob/5df43628fdf08d642be8ba5b3625a6c70731c19c/nixos/modules/services/system/earlyoom.nix#L167

> Do you have this set up working? Any errors on that service?

Yep, commands like

```bash
dbus-send --system / net.nuetzlich.SystemNotifications.Notify 'string:summary text only'
dbus-send --system / net.nuetzlich.SystemNotifications.Notify 'string:summary text' 'string:and body text'
```

send a notification. no errors with `journalctl --user -u systembus-notify.service`. Also, if I run earlyoom directly with `earlyoom -n` instead of through the systemd service enabled by the module, it sends notifications.
