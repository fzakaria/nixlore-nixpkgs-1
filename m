From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsync: fix build with clang + migrate to by-name
Date: Fri, 08 Mar 2024 19:21:20 +0000
Message-ID: <293617.rc1518193976@nixpkgs.nixlore.dev>
In-Reply-To: <293617.patch.2f2224456a3d@nixpkgs.nixlore.dev>
References: <293617@nixpkgs.nixlore.dev> <293617.patch.2f2224456a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293617#discussion_r1518193976
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1wjslvfy76szf0mgg2i9y9q30858xyjn6v2acc24zal76d1m778b";
>    };
>  
> +  env = lib.optionals stdenv.cc.isClang {

```suggestion
  env = lib.optionalAttrs stdenv.cc.isClang {
```
