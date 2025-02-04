From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Tue, 04 Feb 2025 09:27:10 +0000
Message-ID: <378844.rc1940804784@nixpkgs.nixlore.dev>
In-Reply-To: <378844.rc1940729212@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev> <378844.rc1940729212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#discussion_r1940804784
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -47,6 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-vUGD/LxDR3wlR5m0Kd8abldsBC50otL4s31Tey/5gVc=";
>    };
>  
> +  # This patch can be removed with the next openmpi update (>5.0.6)
> +  patches = [
> +    (fetchpatch {

Please also add a `name` attribute to fetchpatch.
