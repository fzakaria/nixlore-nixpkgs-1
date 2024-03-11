From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.references: use `runNixOSTest` instead of `nixosTest`
Date: Mon, 11 Mar 2024 09:46:56 +0000
Message-ID: <292759.rc1519423732@nixpkgs.nixlore.dev>
In-Reply-To: <292759.patch.abf7172bfafd@nixpkgs.nixlore.dev>
References: <292759@nixpkgs.nixlore.dev> <292759.patch.abf7172bfafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292759#discussion_r1519423732
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/references/default.nix b/pkgs/build-support/trivial-builders/test/references/default.nix
> @@ -89,36 +90,41 @@ let
> [...]
>    });
> +
> +  getSelf = lib.getAttrFromPath selfAttrPath;
>  in
> -testers.nixosTest {
> -  name = "nixpkgs-trivial-builders";
> -  nodes.machine = { ... }: {
> +testers.runNixOSTest ({ config, lib, ... }: {

```suggestion
testers.runNixOSTest ({ config, lib, ... }: 
let
  # This test exposes a few attrs that we need to build for NixOS,
  # even if the VM host isn't.
  self = config.node.pkgs.callPackage ./. { };
in
{
```
