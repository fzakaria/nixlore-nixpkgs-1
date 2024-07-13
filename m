From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] move all packages from budgie & budgiePlugins scopes
Date: Sat, 13 Jul 2024 10:52:38 +0000
Message-ID: <326687.rc1676806028@nixpkgs.nixlore.dev>
In-Reply-To: <326687.patch.0470485ff946@nixpkgs.nixlore.dev>
References: <326687@nixpkgs.nixlore.dev> <326687.patch.0470485ff946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326687#discussion_r1676806028
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budgie-session/package.nix b/pkgs/by-name/bu/budgie-session/package.nix
> @@ -38,12 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    patches = [
>      (substituteAll {
>        src = ./fix-paths.patch;
> -      gsettings = "${glib.bin}/bin/gsettings";
> -      dbusLaunch = "${dbus.lib}/bin/dbus-launch";
> -      bash = "${bash}/bin/bash";
> +      gsettings = lib.getExe' glib "gsettings";
> +      dbusLaunch = lib.getExe' dbus "dbus-launch";

(Not a request change) For future reference

https://github.com/NixOS/nixpkgs/blob/452a2137e0e33173e87e2bba01af8394ca8f68b1/pkgs/development/libraries/dbus/default.nix#L108-L109
