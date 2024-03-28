From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 14:43:14 +0000
Message-ID: <287609.rc1543102251@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543102251
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +      # outputs and the contents of `nix-support`, which will be customized.
> +      ''
> +        function replacePropagatedInputs() {
> +          sourcePath=$1
> +          targetPath=$2
> +          targetName=$(basename "$targetPath")
> +
> +          mkdir "$targetPath"

Might this require `-p` in case the path is deeper than one level? And is the targetPath always a directory, never a file?
