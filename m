From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 17:51:26 +0000
Message-ID: <376988.rc1941629120@nixpkgs.nixlore.dev>
In-Reply-To: <376988.rc1938461613@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev> <376988.rc1938461613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#discussion_r1941629120
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -416,6 +404,18 @@ in
>              ${lib.concatMapStringsSep "\n" (file: "  - ${file}") opt.config.files}
>            '';
>          }
> +        {
> +          assertion =
> +            (opt.hostPlatform.isDefined -> builtins.isAttrs cfg.buildPlatform -> !(cfg.buildPlatform ? parsed))

> But there is really no need to be able to access `config.nixpkgs.buildPlatform` etc. at all - you can get that information from `pkgs.stdenv.buildPlatform` etc, right?

It seems that up until now, it was intended for users to be able to read those options. But I agree, accessing `pkgs.stdenv` is better (and is what I do in my configs).

I'm trying to think about whether there's a sane way to _enforce_ that though...

Obviously, the option descriptions should be updated with a note explaining they are write-only, and `pkgs.stdenv` should be read instead.

Perhaps an `apply` function could warn or throw when evaluated (similar to mkRemovedOptionModule), but internal usage could bypass the `apply` by merging the option `definitions` manually?

```nix
# Bypass `apply` function by merging `foo` manually:
(
  lib.modules.mergeDefinitions
    options.foo.loc
    options.foo.type
    options.foo.definitionsWithLocations
).mergedValue
```
