From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: remove systemd and dbus dependencies
Date: Sat, 07 Jun 2025 16:38:17 +0000
Message-ID: <412935.rc2133975055@nixpkgs.nixlore.dev>
In-Reply-To: <412935.rc2128841654@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev> <412935.rc2128841654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935#discussion_r2133975055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
> @@ -100,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags =
>      [
>        "-Ddocs=true"
> +      "-Dsystemd_user_services_dir=${placeholder "out"}/share/systemd/user"

IIRC, the reason we use `/share` is so it is symlinked to Nix user profile.

The standard installation path is in `lib` according to `systemd_user_unit_dir` in `systemd.pc` so most packages use that.

But either path should work per <https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#id-1.8.5>. If we use the standard path, some setup hook will create the symlink probably.
