From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 07:47:11 +0000
Message-ID: <406531.rc2088294931@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087680236@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087680236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2088294931
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cusparselt/extension.nix b/pkgs/development/cuda-modules/cusparselt/extension.nix
> @@ -54,17 +50,12 @@ let
> [...]
> -  redistArch = flags.getRedistArch hostPlatform.system;
>    # platformIsSupported :: Manifests -> Boolean
>    platformIsSupported =
>      { feature, redistrib, ... }:
>      (attrsets.attrByPath [
>        pname
> -      redistArch
> +      redistSystem

Aww, you think that just because their components for system configuration are backwards relative to Nix, we should give it a backwards name?

I'm obviously partial to `redistSystem` and I like that it mirrors `nixSystem`. I also like that I wouldn't have to find and replace all occurrences of it if we keep it :)
