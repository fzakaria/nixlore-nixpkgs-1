From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added an error message when using enableFakechroot under darwin
Date: Wed, 17 Jul 2024 08:02:09 +0000
Message-ID: <327336.rc1680612457@nixpkgs.nixlore.dev>
In-Reply-To: <327336.patch.65edd2da9864@nixpkgs.nixlore.dev>
References: <327336@nixpkgs.nixlore.dev> <327336.patch.65edd2da9864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327336#discussion_r1680612457
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -922,6 +923,9 @@ rec {
>        assert
>        (lib.assertMsg (maxLayers > 1)
>          "the maxLayers argument of dockerTools.buildLayeredImage function must be greather than 1 (current value: ${toString maxLayers})");
> +      assert
> +      (lib.assertMsg (enableFakechroot -> !stdenv.isDarwin)
> +        "cannot use enableFakechroot on Darwin. You can work around this by just using `fakeRootCommands` or cross-compiling/using a VM. There is no alternative for the package proot on darwin. See #327311");

```suggestion
      (lib.assertMsg (enableFakechroot -> !stdenv.isDarwin) ''
        cannot use `enableFakechroot` because `proot` is not portable to Darwin. Workarounds:
              - use `fakeRootCommands` with the restricted `fakeroot` environment
              - cross-compile your packages
              - run your packages in a virtual machine
              Discussion: https://github.com/NixOS/nixpkgs/issues/327311'');
```
