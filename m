From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: init at 0.13.0-alpha.0
Date: Wed, 08 May 2024 16:13:32 +0000
Message-ID: <310141.rc1594291498@nixpkgs.nixlore.dev>
In-Reply-To: <310141.r2046093448@nixpkgs.nixlore.dev>
References: <310141@nixpkgs.nixlore.dev> <310141.r2046093448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310141#discussion_r1594291498
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/default.nix b/pkgs/by-name/ke/keto/default.nix
> @@ -0,0 +1,32 @@
> +{ fetchFromGitHub, buildGoModule, lib, stdenv }:
> +
> +buildGoModule rec {
> +  pname = "keto";
> +  version = "0.13.0-alpha.0";

```suggestion
let
  pname = "keto";
  version = "0.13.0-alpha.0";
in
buildGoModule {
  inherit pname version;
```
Using `rec` is discouraged, please take a look at: https://nix.dev/guides/best-practices#recursive-attribute-set-rec
