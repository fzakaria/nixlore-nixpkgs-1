From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sat, 21 Sep 2024 02:24:23 +0000
Message-ID: <337953.rc1769452751@nixpkgs.nixlore.dev>
In-Reply-To: <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1769452751
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,

```suggestion
  setuptools,
```

The reason we don't use `python3Packages` in python-modules is to make it work with multiple python versions.

```
❯ nix-build -A python311Packages.zulip-emoji-mapping
error:
       … in the condition of the assert statement

         at /home/natsukium/src/private/github.com/natsukium/nixpkgs/lib/customisation.nix:365:17:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |                 ^
          366|       outPath = assert condition; drv.outPath;

       … in the right operand of the OR (||) operator

         at /home/natsukium/src/private/github.com/natsukium/nixpkgs/pkgs/development/interpreters/python/passthrufun.nix:28:45:

           27|         if lib.isDerivation value then
           28|           lib.extendDerivation (valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.") {} value
             |                                             ^
           29|         else

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: zulip-emoji-mapping should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```
