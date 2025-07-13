From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: fix cross compilation
Date: Sun, 13 Jul 2025 22:19:04 +0000
Message-ID: <424930.rc2203541031@nixpkgs.nixlore.dev>
In-Reply-To: <424930.patch.0f56caa881fc@nixpkgs.nixlore.dev>
References: <424930@nixpkgs.nixlore.dev> <424930.patch.0f56caa881fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424930#discussion_r2203541031
X-GitHub-Login: emilazy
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

This is almost certainly wrong, since I think `udev` is only required at runtime. But the Rust per‐platform `pkg-config` stuff seems to be working weirdly. We might have to explicitly set platform‐specific variables for it.
