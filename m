From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sat, 30 Dec 2023 18:06:41 +0000
Message-ID: <277709.rc1438672729@nixpkgs.nixlore.dev>
In-Reply-To: <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev> <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#discussion_r1438672729
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -67,16 +71,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      Foundation
> -      MetalKit
>      ])
> +  ++ lib.optionals metalSupport (with darwin.apple_sdk.frameworks; [
> +    MetalKit
> +  ])
>    ++ lib.optionals cudaSupport [
>      cudatoolkit_joined

This needs to be removed and replaced with individual libraries: https://github.com/ggerganov/llama.cpp/blob/39d8bc71edcb8b6f99d46fa4216af7a15232e218/.devops/nix/package.nix#L92-L103
