From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhugetlbfs: fix cross compile
Date: Sat, 11 Nov 2023 15:41:51 +0000
Message-ID: <266529.rc1390244465@nixpkgs.nixlore.dev>
In-Reply-To: <266529.patch.9f806fc312b4@nixpkgs.nixlore.dev>
References: <266529@nixpkgs.nixlore.dev> <266529.patch.9f806fc312b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266529#discussion_r1390244465
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
>      "EXEDIR=$(bin)/bin"
>      "DOCDIR=$(doc)/share/doc/libhugetlbfs"
>      "MANDIR=$(man)/share/man"
> +  ] ++ lib.optionals (stdenv.buildPlatform.system != stdenv.hostPlatform.system) [
> +    # The ARCH logic defaults to querying `uname`, which will return build platform arch
> +    "ARCH=${stdenv.hostPlatform.system}"

`uname -m` is `stdenv.hostPlatform.uname.processor`

```suggestion
    "ARCH=${stdenv.hostPlatform.uname.processor}"
```
