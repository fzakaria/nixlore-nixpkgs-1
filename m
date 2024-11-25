From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Mon, 25 Nov 2024 08:31:11 +0000
Message-ID: <355122.rc1856109939@nixpkgs.nixlore.dev>
In-Reply-To: <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1856109939
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -30,26 +51,46 @@ stdenv.mkDerivation rec {
> [...]
> +      substituteInPlace src/solvers/CMakeLists.txt \
> +       --replace-fail "@srccadical@" "$PWD/srccadical" \
> +       --replace-fail "@srcglucose@" "$PWD/srcglucose"
> +    ''
> +    + lib.optionalString (!stdenv.cc.isGNU) ''
> +      # goto-gcc rely on gcc
> +      substituteInPlace "regression/CMakeLists.txt" \
> +        --replace "add_subdirectory(goto-gcc)" ""

```suggestion
        --replace-fail "add_subdirectory(goto-gcc)" ""
```
