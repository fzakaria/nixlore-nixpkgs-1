From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Sat, 12 Apr 2025 07:02:11 +0000
Message-ID: <391562.rc2040591747@nixpkgs.nixlore.dev>
In-Reply-To: <391562.patch.44ecf227fca0@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev> <391562.patch.44ecf227fca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#discussion_r2040591747
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -105,6 +105,7 @@ stdenv.mkDerivation rec {
>        ))
>        (lib.withFeature ncursesSupport "ncursesw")
>        (lib.withFeature systemdSupport "systemd")
> +      (lib.withFeatureAs systemdSupport "sysusersdir" "${placeholder "out"}/lib/sysusers.d")
>        (lib.withFeatureAs systemdSupport "systemdsystemunitdir" "${placeholder "bin"}/lib/systemd/system/")

Maybe move sysusersdir so it's next to tmpfilesdir, since they seem to be more similar to each other (same output) than either are to systemdsystemunitdir?
