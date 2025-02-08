From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Sat, 08 Feb 2025 19:17:51 +0000
Message-ID: <367552.rc1947932658@nixpkgs.nixlore.dev>
In-Reply-To: <367552.rc1947895449@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.rc1947895449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1947932658
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
> @@ -19,19 +19,19 @@
> [...]
> -  version = "5.0.0";
> +  version = "5.1.2";
>  
> -  src = fetchurl {
> -    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
> -    hash = "sha256-uXbiuA1XPWZVwQGLh47rKzCZSEUEPWqYALqMuCGA7do=";
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";

`rec` being constant doesn't introduce any overriding traps here, so whether you use `${pname}` or a literal value is a subjective choice. Imo this is nicer because it can be shared across all `gpu-screen-recorder-*` packages.
