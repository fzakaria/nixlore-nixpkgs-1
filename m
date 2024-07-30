From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: add airgap images to passthru attributes
Date: Tue, 30 Jul 2024 19:15:28 +0000
Message-ID: <330838.rc1697457467@nixpkgs.nixlore.dev>
In-Reply-To: <330838.rc1697292147@nixpkgs.nixlore.dev>
References: <330838@nixpkgs.nixlore.dev> <330838.rc1697292147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330838#discussion_r1697457467
X-GitHub-Login: rorosen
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
> +      abort "k3s: airgap images cannot be found automatially for architecture ${stdenv.hostPlatform.linuxArch}, consider using an image archive with an explicit architecture."

Good spot, thanks
