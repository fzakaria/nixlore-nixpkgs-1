From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.references: use `runNixOSTest` instead of `nixosTest`
Date: Mon, 11 Mar 2024 09:36:44 +0000
Message-ID: <292759.rc1519405442@nixpkgs.nixlore.dev>
In-Reply-To: <292759.patch.abf7172bfafd@nixpkgs.nixlore.dev>
References: <292759@nixpkgs.nixlore.dev> <292759.patch.abf7172bfafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292759#discussion_r1519405442
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/references/default.nix b/pkgs/build-support/trivial-builders/test/references/default.nix
> @@ -89,36 +90,41 @@ let
> [...]
>      # Test runs without network, so we don't substitute and prepare our deps
>      nix.settings.substituters = lib.mkForce [ ];
> -    environment.etc."pre-built-paths".source = writeText "pre-built-paths" (
> -      builtins.toJSON [ testScriptBin ]
> -    );
> +    # Use the testScriptBin from guest pkgs.
> +    # It'll always be the (corresponding) linux package, even on non-linux hosts.
> +    environment.systemPackages = [ (getSelf pkgs).testScriptBin ];

```suggestion
    system.extraDependencies = [ (getSelf pkgs).testScriptBin ];
```
