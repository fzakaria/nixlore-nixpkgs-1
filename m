From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deja-dup: 47.0 -> 48.1
Date: Fri, 25 Apr 2025 08:00:49 +0000
Message-ID: <401308.rc2059756319@nixpkgs.nixlore.dev>
In-Reply-To: <401308.patch.9c7ff500697d@nixpkgs.nixlore.dev>
References: <401308@nixpkgs.nixlore.dev> <401308.patch.9c7ff500697d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401308#discussion_r2059756319
X-GitHub-Login: jtojnar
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

```suggestion
    (lib.mesonOption "rclone_command" (lib.getExe rclone))
```
