From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespeed-{go,rust},nixos/librespeed: init
Date: Wed, 02 Oct 2024 21:06:47 +0000
Message-ID: <345505.rc1785250750@nixpkgs.nixlore.dev>
In-Reply-To: <345505.patch.3df910e88d0f@nixpkgs.nixlore.dev>
References: <345505@nixpkgs.nixlore.dev> <345505.patch.3df910e88d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345505#discussion_r1785250750
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librespeed-go/package.nix b/pkgs/by-name/li/librespeed-go/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "librespeed-go";
> +  inherit version src;
> +
> +  vendorHash = "sha256-ev5TEv8u+tx7xIvNaK8b5iq2XXF6I37Fnrr8mb+N2WM=";
> +
> +  ldflags = [
> +    "-w"
> +    "-s"

This strips all symbols from the binary. It might make sense to disable this if `dontStrip` is set, although I am not sure how this functionality is exposed in `buildGoModule`.
