From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (dlang-dfmt): (init at version v0.15.0)
Date: Sun, 29 Oct 2023 16:51:57 +0000
Message-ID: <264148.rc1375472474@nixpkgs.nixlore.dev>
In-Reply-To: <264148.patch.44ba2bae25b2@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev> <264148.patch.44ba2bae25b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148#discussion_r1375472474
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
> @@ -0,0 +1,141 @@
> +{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, lib ? pkgs.lib
> +, dtools ? pkgs.dtools or pkgs.rdmd, dmd ? pkgs.dmd, dcompiler ? dmd
> +, dub ? pkgs.dub }:

`pkgs` should almost never be used as an argument to functions which get called with `callPackage`. Let's remove it.

I've also intercalated the arguments with newlines to make it easier to review the diffs in the future, when people introduce or remove arguments.

```suggestion
{ lib
, stdenv
, dtools
, dmd
, dcompiler ? dmd
, dub
}:
```
