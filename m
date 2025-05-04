From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argocd: 2.14.10 -> 2.14.11
Date: Sun, 04 May 2025 09:24:16 +0000
Message-ID: <402029.rc2072566783@nixpkgs.nixlore.dev>
In-Reply-To: <402029.patch.0c5cbd76d680@nixpkgs.nixlore.dev>
References: <402029@nixpkgs.nixlore.dev> <402029.patch.0c5cbd76d680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402029#discussion_r2072566783
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -27,6 +28,7 @@ buildGoModule rec {
>    ldflags =
>      let
>        package_url = "github.com/argoproj/argo-cd/v2/common";
> +      kubectl_version = builtins.getEnv "KUBECTL_VERSION";

How did you test that? In my understanding builtins.getEnv get KUBECTL_VERSION from the environment of the nix-build and won't be available with pure builds (i.e. in flakes)?

To just KUBECTL_VERSION from prePatchPhase here, it whould be good enough to just use the env var directly below.

also: style: both variables should use camelCase, not snake_case.
