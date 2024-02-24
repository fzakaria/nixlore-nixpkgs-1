From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: fix cross compilation
Date: Sat, 24 Feb 2024 21:50:13 +0000
Message-ID: <290761.rc1501703077@nixpkgs.nixlore.dev>
In-Reply-To: <290761.patch.dfdf0cea5cbc@nixpkgs.nixlore.dev>
References: <290761@nixpkgs.nixlore.dev> <290761.patch.dfdf0cea5cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290761#discussion_r1501703077
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
> @@ -1,65 +1,61 @@
> [...]
> +, fixDarwinDylibNames
> +, testers
> +}:
>  
>  let
> -  make-icu = (import ./make-icu.nix) {
> -    inherit stdenv lib fetchurl fixDarwinDylibNames testers;
> +  make-icu = args: import ./make-icu.nix args {

```suggestion
  make-icu = import ./make-icu.nix {
```
