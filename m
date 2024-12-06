From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: add airgap images to passthru attributes
Date: Fri, 06 Dec 2024 01:57:07 +0000
Message-ID: <330838.rc1872462024@nixpkgs.nixlore.dev>
In-Reply-To: <330838.patch.eeacf85fb9e4@nixpkgs.nixlore.dev>
References: <330838@nixpkgs.nixlore.dev> <330838.patch.eeacf85fb9e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330838#discussion_r1872462024
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -122,6 +125,39 @@ let
> [...]
> +  # aarch64 (arm64) and x86_64 (amd64), aborts on other architectures.
> +  airgapImages = fetchurl (
> +    if stdenv.isAarch64 then
> +      imagesVersions.${findImagesArchive "arm64"}
> +    else if stdenv.isx86_64 then
> +      imagesVersions.${findImagesArchive "amd64"}
> +    else
> +      abort "k3s: airgap images cannot be found automatically for architecture ${stdenv.hostPlatform.linuxArch}, consider using an image archive with an explicit architecture."

FYI don't use abort in nixpkgs unless absolutely needed, use throw instead because that doesn't abort evaluation when evaluating the whole set.

I'll fix it https://www.github.com/NixOS/nixpkgs/pull/341067
