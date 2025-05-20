From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: add a test to track upstream's packaging
Date: Tue, 20 May 2025 08:29:10 +0000
Message-ID: <408653.rc2097323881@nixpkgs.nixlore.dev>
In-Reply-To: <408653.patch.989ea05ca537@nixpkgs.nixlore.dev>
References: <408653@nixpkgs.nixlore.dev> <408653.patch.989ea05ca537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408653#discussion_r2097323881
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
> @@ -79,8 +79,37 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +            outputHash = "sha256-O290IaZj50YwuCPtzyeAK9pMSseZpBwgXHG/lpVfzFY=";
> +            outputHashMode = "recursive";
> +          }
> +          ''
> +            echo "# upstream packaging code (for reference only)" > $out
> +            cat ${finalAttrs.src}/home-manager/default.nix >> $out
> +          '';
> +    };

See previous discussions of `passthru.tests.upstreamPackaging` [here](https://github.com/NixOS/nixpkgs/pull/408653/files#r2095399096). I have marked the old thread as resolved such that it would not break the diff view in halves.
