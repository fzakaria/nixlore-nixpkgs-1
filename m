From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Sun, 21 Sep 2025 17:29:46 +0000
Message-ID: <402741.rc2366318864@nixpkgs.nixlore.dev>
In-Reply-To: <402741.r3250098239@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev> <402741.r3250098239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#discussion_r2366318864
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -255,6 +255,15 @@ rec {
> [...]
> +    system:
> +    makeIso {
> +      module = ./modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix;
> +      type = "graphical";
> +      inherit system;
> +    }
> +  );
> +

We shouldn't have anything in `release.nix` for it, so that Hydra doesn't build anything new. The manual already describes how to use the profiles in `modules/installer/cd-dvd/` to build ISOs manually, so I think simply having the COSMIC module in there is sufficient to enable users to build their own COSMIC ISOs.
