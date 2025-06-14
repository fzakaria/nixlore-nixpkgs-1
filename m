From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_2: 2.2.7 -> 2.2.8
Date: Sat, 14 Jun 2025 00:23:48 +0000
Message-ID: <416236.rc2146312606@nixpkgs.nixlore.dev>
In-Reply-To: <416236.rc2145022490@nixpkgs.nixlore.dev>
References: <416236@nixpkgs.nixlore.dev> <416236.rc2145022490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416236#discussion_r2146312606
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -263,22 +264,31 @@ let
> [...]
> +          ) innerArgs;
> +
> +          inherit tests;
> +        }
> +        // lib.optionalAttrs (kernelModuleAttribute != "zfs_unstable") {
> +          updateScript = nix-update-script {
> +            extraArgs = [
> +              "--version-regex=^zfs-(${lib.versions.major version}\\.${lib.versions.minor version}\\.[0-9]+)"

Yea I think it should be fine, bringing it up to at least discuss it and validate :slightly_smiling_face:
