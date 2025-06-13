From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_2: 2.2.7 -> 2.2.8
Date: Fri, 13 Jun 2025 12:42:47 +0000
Message-ID: <416236.rc2145014726@nixpkgs.nixlore.dev>
In-Reply-To: <416236.patch.745f2c79c539@nixpkgs.nixlore.dev>
References: <416236@nixpkgs.nixlore.dev> <416236.patch.745f2c79c539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416236#discussion_r2145014726
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -263,22 +264,31 @@ let
> [...]
> +        }
> +        // lib.optionalAttrs (kernelModuleAttribute != "zfs_unstable") {
> +          updateScript = nix-update-script {
> +            extraArgs = [
> +              "--version-regex=^zfs-(${lib.versions.major version}\\.${lib.versions.minor version}\\.[0-9]+)"
> +              "--override-filename=pkgs/os-specific/linux/zfs/${lib.versions.major version}_${lib.versions.minor version}.nix"
> +            ];
> +          };

:heart:
