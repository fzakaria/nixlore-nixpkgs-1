From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deja-dup: 47.0 -> 48.1
Date: Sun, 27 Apr 2025 03:18:26 +0000
Message-ID: <401308.rc2061981631@nixpkgs.nixlore.dev>
In-Reply-To: <401308.patch.9c7ff500697d@nixpkgs.nixlore.dev>
References: <401308@nixpkgs.nixlore.dev> <401308.patch.9c7ff500697d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401308#discussion_r2061981631
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deja-dup/package.nix b/pkgs/by-name/de/deja-dup/package.nix
> @@ -66,8 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    mesonFlags = [
> -    "-Dduplicity_command=${lib.getExe duplicity}"
> -    "-Drclone_command=${lib.getExe rclone}"
> +    (lib.mesonOption "duplicity_command" (lib.getExe duplicity))
> +    (lib.mesonOption "restic_command" (lib.getExe rclone))
> +    (lib.mesonOption "restic_command" (lib.getExe restic))

We also need `(lib.mesonOption "enable_restic" "true")` here so that deja-dup is compiled with Restic support.
