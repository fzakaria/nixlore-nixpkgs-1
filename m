From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Fri, 03 Jan 2025 21:46:50 +0000
Message-ID: <366922.rc1902192047@nixpkgs.nixlore.dev>
In-Reply-To: <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev> <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#discussion_r1902192047
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -104,7 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # Non-typical naming confuses libtool which then refuses to use zlib's DLL
>      # in some cases, e.g. when compiling libpng.
>      + lib.optionalString (stdenv.hostPlatform.isMinGW && shared) ''
> -      ln -s zlib1.dll $out/bin/libz.dll
> +      mv $out/{lib,bin}

I think this is too aggressive. Probably needs to be something like:

```suggestion
      mkdir -p $out/bin
      mv $out/lib/*.dll* $out/bin/
```

Even that is too aggressive for a generic, as the convention is typically to have the DLL file under `/bin` and the `.dll.a` file under `/lib`, but I don't see a `.dll.a` file with zlib, so the above is probably fine for this use case.
