From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamemode: 1.7 -> 1.8.1
Date: Mon, 25 Dec 2023 09:46:36 +0000
Message-ID: <272943.rc1436039209@nixpkgs.nixlore.dev>
In-Reply-To: <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev> <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943#discussion_r1436039209
X-GitHub-Login: gepbird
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

Did you mean this?
```suggestion
    # Meson installs internal executables to $out/lib by default, but
```
