From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11.mkDriver: use finalAttrs; use fabricmanagerVersion
Date: Wed, 02 Jul 2025 18:20:46 +0000
Message-ID: <421871.rc2180705518@nixpkgs.nixlore.dev>
In-Reply-To: <421871@nixpkgs.nixlore.dev>
References: <421871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421871#discussion_r2180705518
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
> @@ -10,12 +10,12 @@ nvidia_x11: sha256:
>  
>  stdenv.mkDerivation {
>    pname = "nvidia-persistenced";
> -  version = nvidia_x11.persistencedVersion;
> +  version = nvidia_x11.passthru.persistencedVersion;

imo this is ugly, might be better to pass persistencedVersion as function param and remove it from passthru?
