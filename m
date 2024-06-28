From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] batik: refactor, modernize
Date: Fri, 28 Jun 2024 07:19:25 +0000
Message-ID: <323099.rc1658270280@nixpkgs.nixlore.dev>
In-Reply-To: <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
References: <323099@nixpkgs.nixlore.dev> <323099.patch.82b74001f064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323099#discussion_r1658270280
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batik/package.nix b/pkgs/by-name/ba/batik/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "batik";
> +  version = "1.17";
> +
> +  src = fetchurl {
> +    url = "mirror://apache/xmlgraphics/batik/binaries/batik-bin-${version}.tar.gz";

```suggestion
    url = "mirror://apache/xmlgraphics/batik/binaries/batik-bin-${finalAttrs.version}.tar.gz";
```
