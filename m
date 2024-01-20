From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: relocate proprietary-compiler-specific material
Date: Sat, 20 Jan 2024 15:42:04 +0000
Message-ID: <282220.rc1460506620@nixpkgs.nixlore.dev>
In-Reply-To: <282220.rc1460466784@nixpkgs.nixlore.dev>
References: <282220@nixpkgs.nixlore.dev> <282220.rc1460466784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282220#discussion_r1460506620
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -112,7 +112,7 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
>          useCcForLibs = true;
>          gccForLibs = ccForLibs-wrapper.cc;
>        };
> -      cxxStdlibDir = ccForLibs-wrapper.cxxStdlib.solib;
> +      cxxStdlibDir = ccForLibs-wrapper.cxxStdlib.solib or (throw "necessary to fix CI");

This branch is now reachable in the default (save for allowUnfree) instantiation of Nixpkgs and breaks the eval:

```
❯ NIXPKGS_ALLOW_UNFREE=1 nix-instantiate '.' -A tests.cuda
...

       error: necessary to fix CI
```
