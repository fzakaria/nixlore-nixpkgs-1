From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: fix compilation with GCC14
Date: Mon, 30 Dec 2024 12:37:42 +0000
Message-ID: <369323.rc1899516777@nixpkgs.nixlore.dev>
In-Reply-To: <369323.patch.6245ca9cbbb4@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev> <369323.patch.6245ca9cbbb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323#discussion_r1899516777
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
> @@ -2,28 +2,37 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "cgdb";
>    version = "0.8.0";
>  
>    src = fetchurl {
> -    url = "https://cgdb.me/files/${pname}-${version}.tar.gz";
> +    url = "https://cgdb.me/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://cgdb.me/files/cgdb-${finalAttrs.version}.tar.gz";
```

this was fine with rec but can't use `finalAttrs.pname` in the url as the url is the same regardless of what an override does to pname.
