From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-smalltalk: fix build
Date: Sun, 26 May 2024 13:38:59 +0000
Message-ID: <314810.rc1615205442@nixpkgs.nixlore.dev>
In-Reply-To: <314810.patch.7619c9693e02@nixpkgs.nixlore.dev>
References: <314810@nixpkgs.nixlore.dev> <314810.patch.7619c9693e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314810#discussion_r1615205442
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnu-smalltalk/default.nix b/pkgs/development/compilers/gnu-smalltalk/default.nix
> @@ -25,6 +25,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "1k2ssrapfzhngc7bg1zrnd9n2vyxp9c9m70byvsma6wapbvib6l1";
>    };
>  
> +  patches = [ ./fix_mkorder.patch ];

```suggestion
  patches = [
     # <Explain why this patch is needed>
    ./0000-fix_mkorder.patch
  ];
```
Since patches aren't commutative (except maybe in Darcs), you should number them.
