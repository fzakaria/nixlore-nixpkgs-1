From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 16:52:07 +0000
Message-ID: <295557.rc1527561425@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527492565@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527492565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527561425
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,188 +13,243 @@ let cross = if crossSystem != null
> [...]
> -      ${lib.optionalString stdenv.targetPlatform.isx86_64 ''
> -        nuke-refs $out/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
> -      ''}
> +      nuke-refs $out/lib/system/*
> +      nuke-refs unpack/bin/*
> +
> +      # remove reference present in aarch64. however `@executable_path/../libobjc.A.dylib`
> +      # looks like perhaps should be `@executable_path/../lib/libobjc.A.dylib`

 from some trial and error. when linking to `CoreFoundation.tbd` and modifying the contents of `libraries: ['@executable_path/..//llibobjc.A.dylib']`
- `@executable_path` represents the current directory of the linker
- `@loader_path` represents the current directory of the CoreFoundation.tbd
- if the basename is `libobjc.A.dylib` it doesn't matter what the parent is, link will succeed
- renaming the `libobjc.A.tbd` -> `llibobj.A.tbd` will create linker errors if path is not correct

so using `@loader_path` seems like it is correct except if the file is symlinked then `@loader_path` is relative to the symlink and not the target. which breaks. this is not the case for rpaths in dylibs as `@loader_path` through a symlink always seems to be the location of the target.

anyway, it seems like these files need to be patched with an absolute path.
