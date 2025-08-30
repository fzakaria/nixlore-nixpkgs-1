From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Sat, 30 Aug 2025 00:06:13 +0000
Message-ID: <417062.rc2311686266@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2304692444@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2304692444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2311686266
X-GitHub-Login: booxter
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

Since the fork package is used by libkrun-efi only, I don't think we need a separate package. Just put the derivation inline. (Thanks for sticking with the PR through iterations, appreciate it.)
