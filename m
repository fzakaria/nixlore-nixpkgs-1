From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamemode: 1.7 -> 1.8.1
Date: Wed, 27 Dec 2023 13:31:01 +0000
Message-ID: <272943.rc1437044071@nixpkgs.nixlore.dev>
In-Reply-To: <272943.rc1436039209@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev> <272943.rc1436039209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943#discussion_r1437044071
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -66,24 +58,20 @@ stdenv.mkDerivation rec {
> [...]
> -    # (the default behaviour in the meson hook).
> -    "--libexecdir=${placeholder "out"}/libexec"
> -
> +    "-Dwith-pam-limits-dir=etc/security/limits.d"
>      "-Dwith-systemd-user-unit-dir=lib/systemd/user"
> +    "-Dwith-systemd-group-dir=lib/sysusers.d"
> +
> +    # Meson installs internal executables to $lib/lib by default, but

Yep! When `"lib"` is in `outputs`, the meson builder by default will install these to the `$lib` output, but they should be installed under `$out/libexec`.

I'll update this comment to make it clearer.
