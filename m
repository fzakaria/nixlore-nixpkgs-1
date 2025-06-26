From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-calc: 2.3.1 -> 2.3.2
Date: Thu, 26 Jun 2025 06:50:37 +0000
Message-ID: <416452.rc2168299799@nixpkgs.nixlore.dev>
In-Reply-To: <416452.patch.9e3145ac37be@nixpkgs.nixlore.dev>
References: <416452@nixpkgs.nixlore.dev> <416452.patch.9e3145ac37be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416452#discussion_r2168299799
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-calc/package.nix b/pkgs/by-name/ro/rofi-calc/package.nix
> @@ -37,12 +39,16 @@ stdenv.mkDerivation rec {
> [...]
> -    sed "s|qalc_binary = \"qalc\"|qalc_binary = \"${libqalculate}/bin/qalc\"|" -i src/calc.c
> +    substituteInPlace src/calc.c --replace-fail \
> +      "qalc_binary = \"qalc\"" \
> +      "qalc_binary = \"${libqalculate}/bin/qalc\""
> +
> +    substituteInPlace src/meson.build --replace-fail \
> +      "rofi.get_variable('pluginsdir')" \
> +      "'$out/rofi/lib'"

How did you confirm this still works? Patching the configure script with `echo $out...` is evaluated at configure time. But this seems like a hardcoded string for meson?
