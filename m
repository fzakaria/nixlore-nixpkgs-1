From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: add a test to track upstream's packaging
Date: Mon, 19 May 2025 10:30:43 +0000
Message-ID: <408653.rc2095399096@nixpkgs.nixlore.dev>
In-Reply-To: <408653.patch.989ea05ca537@nixpkgs.nixlore.dev>
References: <408653@nixpkgs.nixlore.dev> <408653.patch.989ea05ca537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408653#discussion_r2095399096
X-GitHub-Login: drupol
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

Where is this hash coming from ?! Should it be updated from time to time?
