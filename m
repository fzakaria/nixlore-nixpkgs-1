From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 25 Jan 2025 18:53:31 +0000
Message-ID: <369283.rc1929593078@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1929521076@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1929521076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1929593078
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenvNoCC.mkDerivation (
> +  (cleanAttrs attrs)
> +  // {
> +    name = "typst-package-${attrs.pname}-${attrs.version}";
> +
> +    installPhase =
> +      let
> +        outDir = "$out/lib/${attrs.pname}/${attrs.version}";

Sure, that makes sense. Fixed
