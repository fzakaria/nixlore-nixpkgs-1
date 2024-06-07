From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinocchio: deactivate one failing test under aarch64-linux
Date: Fri, 07 Jun 2024 07:10:33 +0000
Message-ID: <317869.rc1630750025@nixpkgs.nixlore.dev>
In-Reply-To: <317869.patch.b95e642ab661@nixpkgs.nixlore.dev>
References: <317869@nixpkgs.nixlore.dev> <317869.patch.b95e642ab661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317869#discussion_r1630750025
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
> @@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-h4NzfS27+jWyHbegxF+pgN6JzJdVAoM16J6G/9uNJc4=";
>    };
>  
> +  # test failure, ref https://github.com/stack-of-tasks/pinocchio/issues/2277
> +  prePatch = lib.optionals (stdenv.isLinux && stdenv.isAarch64) ''
> +    substituteInPlace unittest/add_pinocchio_unit_test(force) \
> +      --replace "add_pinocchio_unit_test(force)" ""

```suggestion
      --replace-fail "add_pinocchio_unit_test(force)" ""
```
