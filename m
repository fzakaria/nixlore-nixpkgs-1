From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: patch test needspkgmod.d
Date: Tue, 03 Dec 2024 20:52:29 +0000
Message-ID: <351090.rc1868352908@nixpkgs.nixlore.dev>
In-Reply-To: <351090.rc1866528796@nixpkgs.nixlore.dev>
References: <351090@nixpkgs.nixlore.dev> <351090.rc1866528796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351090#discussion_r1868352908
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
> @@ -82,6 +82,13 @@ stdenv.mkDerivation (finalAttrs: {
>        extraPrefix = "dmd/";
>        hash = "sha256-N21mAPfaTo+zGCip4njejasraV5IsWVqlGR5eOdFZZE=";
>      })
> +  ] ++ lib.optionals (lib.versionOlder version "2.111.0") [
> +    (fetchpatch {
> +      url = "https://github.com/dlang/dmd/commit/dfe0f34b2aa59e6cf4526c9af8069e08638149bc.patch";

@Aleksanaa Wouldn't it be more appropriate to replace it with the hash of the merged commit
```suggestion
      url = "https://github.com/dlang/dmd/commit/fdd25893e0ac04893d6eba8652903d499b7b0dfc.patch";
```
