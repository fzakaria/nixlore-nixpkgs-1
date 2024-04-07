From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 07 Apr 2024 12:49:54 +0000
Message-ID: <288841.rc1554962096@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1553821099@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1553821099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1554962096
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19100,6 +19100,9 @@ with pkgs;
>  
>    inotify-tools = callPackage ../development/tools/misc/inotify-tools { };
>  
> +  inherit (callPackages ../applications/misc/inochi2d { })

The way it'd work is that you have a default.nix which in turn `callPackage`'s the individual packages and the builder.

This default.nix needs some generic arguments such as `callPackage` itself and lib perhaps. It'd look a little like this:

```Nix
{
  lib,
  callPackage,
}:

{
  inochi-creator = callPackage ./creator.nix { };
  inochi-session = callPackage ./creator.nix { };
  mkGeneric = callPackage ./generic.nix { };
}
```

You'd pass `mkGeneric` to the other packages by either making it a `rec` attrset or I believe you could also simply create a new scope which I think is what Emacs does.

What I hadn't considered though is that the `mkGeneric` abstraction basically contains all the deps worth overriding.

I have a new idea though:

```Nix
{
  lib,
  buildDubPackage,
  fetchFromGitHub,
  writeShellScriptBin,

  ...
}:

let
  mkGeneric = ...;
in

{
  inochi-creator = mkGeneric ./creator.nix;
  inochi-session = mkGeneric ./creator.nix;
  inherit mkGeneric;
}
```

I'd still prefer if mkGeneric was somehow outside of this file but that'd be a bit tricky; requiring passing through the args.
