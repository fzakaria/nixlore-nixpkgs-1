From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Wed, 27 Aug 2025 16:59:10 +0000
Message-ID: <417062.rc2304692444@nixpkgs.nixlore.dev>
In-Reply-To: <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2304692444
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  buildInputs = [
> +    libepoxy
> +    rutabaga_gfx
> +    (virglrenderer.overrideAttrs (
> +      finalAttrs: _: {

This looks very brittle. It would probably be better to have a separate package for it, if we absolutely must package it. Do they not plan to upstream these changes?
