From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.packages.ghc865Binary.exceptions:_resto?= =?utf-8?q?re_package,_use_0.10.7=E2=80=A6?=
Date: Wed, 03 Jan 2024 01:50:02 +0000
Message-ID: <278310.rc1440002866@nixpkgs.nixlore.dev>
In-Reply-To: <278310.patch.99a8b82c3e79@nixpkgs.nixlore.dev>
References: <278310@nixpkgs.nixlore.dev> <278310.patch.99a8b82c3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278310#discussion_r1440002866
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -95,7 +95,7 @@ self: super: {
>    ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser super.ghc-lib-parser-ex;
>  
>    # This became a core library in ghc 8.10., so we don’t have an "exception" attribute anymore.
> -  exceptions = null;
> +  exceptions = super.exceptions_0_10_7;

I think this should technically be `self` (which would continue to work in the case where an end-user's overlay modified the `exceptions_0_10_7` package):

```suggestion
  exceptions = self.exceptions_0_10_7;
```
