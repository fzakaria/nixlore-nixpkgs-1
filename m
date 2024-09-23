From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: fix with nix-upgrade
Date: Mon, 23 Sep 2024 14:26:48 +0000
Message-ID: <343709.rc1771566449@nixpkgs.nixlore.dev>
In-Reply-To: <343709.rc1770563366@nixpkgs.nixlore.dev>
References: <343709@nixpkgs.nixlore.dev> <343709.rc1770563366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343709#discussion_r1771566449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1293,7 +1293,8 @@ won't take effect until you reboot the system.
>                  units_to_reload.insert(unit.to_string(), ());
>                  record_unit(RELOAD_LIST_FILE, &unit)
>              }
> -        } else {
> +        // systemd creates a transient mount unit for /nix/store, that we shouldn't try to unmount
> +        } else if !matches!(mountpoint.as_str(), "/nix/store") {

Same as IgnoreOnIsolate, it's `GetUnit()` in https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.systemd1.html
so additional dbus call is needed. 
It's just not clear to me how to do this with the generated dbus interface:
https://gist.github.com/Mic92/37f1789f9bfc91fa7376845442fa6d80
