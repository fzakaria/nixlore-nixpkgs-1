From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argocd: 2.14.10 -> 2.14.11
Date: Sun, 04 May 2025 09:32:27 +0000
Message-ID: <402029.rc2072568557@nixpkgs.nixlore.dev>
In-Reply-To: <402029.rc2072566783@nixpkgs.nixlore.dev>
References: <402029@nixpkgs.nixlore.dev> <402029.rc2072566783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402029#discussion_r2072568557
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -27,6 +28,7 @@ buildGoModule rec {
>    ldflags =
>      let
>        package_url = "github.com/argoproj/argo-cd/v2/common";
> +      kubectl_version = builtins.getEnv "KUBECTL_VERSION";

I've not tested using a flake, my approach was to have an easy way to pass around a value that could potentially change on new releases and since builds are hermetic just decided to set up an envar and pass it around for an ldflag.

the style makes sense yeah, I wanted to keep it as similar as when I started working on the PR but I can update it
