From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: add a test to track upstream's packaging
Date: Mon, 19 May 2025 13:17:42 +0000
Message-ID: <408653.rc2095696477@nixpkgs.nixlore.dev>
In-Reply-To: <408653.rc2095399096@nixpkgs.nixlore.dev>
References: <408653@nixpkgs.nixlore.dev> <408653.rc2095399096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408653#discussion_r2095696477
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
> @@ -79,8 +79,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +        Otherwise we might have to modify ours accordingly.
> +        This is a fixed-output derivation triggered by version bumps.
> +      */
> +      upstreamPackaging =
> +        runCommand "home-manager-${finalAttrs.version}.nix"
> +          {
> +            outputHashMode = "recursive";
> +            outputHash = "sha256-O290IaZj50YwuCPtzyeAK9pMSseZpBwgXHG/lpVfzFY=";

I updated the docstring. Is it better (or worse)? 🤯 In any case, I am fine without this test if it feels too convoluted.
