From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 14:25:29 +0000
Message-ID: <406531.rc2089084193@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087680236@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087680236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2089084193
X-GitHub-Login: SomeoneSerge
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

But `nixSystem` is also something we only have in `cuda-modules/`. My logic behind the `nvidia` suffix is that it's used for the runfile too, and it serves the same function as Nixpkgs' "system", just written in a different style (nvidia style?)
