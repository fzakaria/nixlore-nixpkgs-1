From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.2.2 -> 4.3.0, cleanup
Date: Fri, 14 Mar 2025 15:17:50 +0000
Message-ID: <389544.rc1995765974@nixpkgs.nixlore.dev>
In-Reply-To: <389544.patch.9c40ae032ac9@nixpkgs.nixlore.dev>
References: <389544@nixpkgs.nixlore.dev> <389544.patch.9c40ae032ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389544#discussion_r1995765974
X-GitHub-Login: JohnRTitor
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

I think these lines could use a bit cleanup, seems like you are repeating yourself
