From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Mon, 10 Aug 2026 08:32:53 +0000
Message-ID: <399463.rc3747860843@nixpkgs.nixlore.dev>
In-Reply-To: <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r3747860843
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,288 @@
> [...]
> +      lib,
> +      rustPlatform,
> +      pkg-config,
> +      perl,
> +      openssl,
> +      ...
> +    }:
> +    rustPlatform.buildRustPackage (finalAttrs: rec {

Unless I'm mistaken you will want to add `strictDeps` and `__structuredAttrs` to the sub-packages here too.
