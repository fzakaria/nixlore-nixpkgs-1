From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Wed, 13 Mar 2024 16:57:04 +0000
Message-ID: <281576.rc1523620525@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1523620525
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -37,7 +37,7 @@ mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>    ] ++ lib.optionals cudaSupport [
> -    cudaPackages.autoAddOpenGLRunpathHook
> +    cudaPackages.autoAddDriverRunpathHook

One last cosmetic thing, and I'm only bringing this up because we're changing a name which we don't do often: do we really want to keep the `Hook` suffix around?..

Grepping for `makeSetupHook {` I see there's a bunch of examples (unfamiliar to me) which don't follow the convention: `makeGCOVReport`, `moveBuildTree`, `useOldCXXAbi`, `copyDesktopItems`, `setJavaClassPath`, etc, etc...


Should we simply make this `autoAddDriverRunpath`?
