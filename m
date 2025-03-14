From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.2.2 -> 4.3.0, cleanup
Date: Fri, 14 Mar 2025 15:23:40 +0000
Message-ID: <389544.rc1995774625@nixpkgs.nixlore.dev>
In-Reply-To: <389544.rc1995765974@nixpkgs.nixlore.dev>
References: <389544@nixpkgs.nixlore.dev> <389544.rc1995765974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389544#discussion_r1995774625
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -46,25 +46,28 @@ let
> [...]
>          extraConfigureFlags = [
> -          "--without-conmon"
> +          # Do not build squashfuse from the Git submodule sources, use Nixpkgs provided version
>            "--without-squashfuse"
> +          # Disable subid as it requires (unavailable?) libsubid headers:
> +          # > libsubid headers are required to build Singularity with libsubid support.
> +          # > To disable libsubid support run mconfig using '--without-libsubid'.
> +          # > Without libsubid support, singularity will not honor nss subid configuration.

Done
