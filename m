From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: Implement full upstream test suite in nixosTests.stargazer
Date: Fri, 19 Jan 2024 21:36:59 +0000
Message-ID: <272779.rc1459817884@nixpkgs.nixlore.dev>
In-Reply-To: <272779.patch.40eccbfa8702@nixpkgs.nixlore.dev>
References: <272779@nixpkgs.nixlore.dev> <272779.patch.40eccbfa8702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272779#discussion_r1459817884
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/stargazer.nix b/nixos/tests/web-servers/stargazer.nix
> @@ -1,4 +1,45 @@
>  { pkgs, lib, ... }:
> +let
> +  inherit (pkgs.stargazer) src;
> +  test_script = pkgs.stdenv.mkDerivation rec {
> +    pname = "stargazer-test-script";
> +    inherit (pkgs.stargazer) version;
> +    inherit src;

```suggestion
    inherit (pkgs.stargazer) version src;
```
