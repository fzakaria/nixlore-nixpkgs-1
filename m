From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:16:28 +0000
Message-ID: <369283.rc1902047040@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902047040
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenvNoCC.mkDerivation (
> +  attrs
> +  // (with attrs; rec {
> +    name = lib.concatStringsSep "-" [
> +      typstPkgPrefix
> +      pname
> +      version
> +    ];

```suggestion
    name = "typst-package-${pname}-${version}";
```
No reason to make this complicated.
