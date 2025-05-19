From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: add a test to track upstream's packaging
Date: Mon, 19 May 2025 12:52:46 +0000
Message-ID: <408653.rc2095646509@nixpkgs.nixlore.dev>
In-Reply-To: <408653.rc2095399096@nixpkgs.nixlore.dev>
References: <408653@nixpkgs.nixlore.dev> <408653.rc2095399096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408653#discussion_r2095646509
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

Let me try to improve the docstring such that it is more descriptive 😆 I am terrible at writing docs...
