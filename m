From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: add a test to track upstream's packaging
Date: Mon, 19 May 2025 12:46:18 +0000
Message-ID: <408653.rc2095634142@nixpkgs.nixlore.dev>
In-Reply-To: <408653.rc2095399096@nixpkgs.nixlore.dev>
References: <408653@nixpkgs.nixlore.dev> <408653.rc2095399096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408653#discussion_r2095634142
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

> Where is this hash coming from?!

This is the hash of https://github.com/nix-community/home-manager/blob/master/home-manager/default.nix.

> Should it be updated from time to time?

Yes! It forms a fixed-output derivation that will fail (by design) as soon as https://github.com/nix-community/home-manager/blob/master/home-manager/default.nix is changed upstream, which serves as an indicator that we should probably change the `package.nix` in here as well. I think it is maintainable because:
- this is from `passthru.tests` so it would not fail the original package, and
- from [the history](https://github.com/nix-community/home-manager/commits/master/home-manager/default.nix) it doesn't change very often so we don't actually need to update the hash too frequently.

Still, maybe this is too radical? If so, I am willing to remove this test.
