From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: fix with nix-upgrade
Date: Mon, 23 Sep 2024 11:13:41 +0000
Message-ID: <343709.rc1771215144@nixpkgs.nixlore.dev>
In-Reply-To: <343709.rc1770563366@nixpkgs.nixlore.dev>
References: <343709@nixpkgs.nixlore.dev> <343709.rc1770563366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343709#discussion_r1771215144
X-GitHub-Login: arianvp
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

I think `stc` shouldn't touch _any_ transient units.  Same reason why transient units have `IgnoreOnIsolate=yes`.  Otherwise you'll kill things like people's graphical applications in GNOME and kill their docker containers
