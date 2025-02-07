From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_oc: add driver runpath hook
Date: Fri, 07 Feb 2025 07:43:40 +0000
Message-ID: <377684.rc1946085380@nixpkgs.nixlore.dev>
In-Reply-To: <377684.patch.d1e4dfa05782@nixpkgs.nixlore.dev>
References: <377684@nixpkgs.nixlore.dev> <377684.patch.d1e4dfa05782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377684#discussion_r1946085380
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia_oc/package.nix b/pkgs/by-name/nv/nvidia_oc/package.nix
> @@ -1,8 +1,9 @@
>  {
> -  lib,
> -  fetchFromGitHub,
>    rustPlatform,
> +  fetchFromGitHub,
> +  autoAddDriverRunpath,
>    versionCheckHook,
> +  lib,

`lib` is an exception and should always be the first element. Please bring it back to the top.
