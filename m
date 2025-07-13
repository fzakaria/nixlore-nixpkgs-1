From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: fix cross compilation
Date: Sun, 13 Jul 2025 22:57:22 +0000
Message-ID: <424930.rc2203581643@nixpkgs.nixlore.dev>
In-Reply-To: <424930.rc2203541031@nixpkgs.nixlore.dev>
References: <424930@nixpkgs.nixlore.dev> <424930.rc2203541031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424930#discussion_r2203581643
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thin-provisioning-tools/package.nix b/pkgs/by-name/th/thin-provisioning-tools/package.nix
> @@ -19,13 +18,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [
> +  strictDeps = true;
> +  depsBuildBuild = [
>      pkg-config
> +    lvm2
> +    udev

I mean, it does work though, no? Is it an issue that it's like this?
