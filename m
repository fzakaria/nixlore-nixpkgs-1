From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 25 Jan 2025 10:45:08 +0000
Message-ID: <369283.rc1929521076@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1929521076
X-GitHub-Login: ShamrockLee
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

If Typst adopts some foreign-function interface and other projects come with their "Typst bindings," a Typst package might be packaged as part of other libraries, and it would be great to place them in different sub-directories.
```suggestion
        outDir = "$out/lib/typst_packages/${attrs.pname}/${attrs.version}";
```
