From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] berry: fix darwin build
Date: Tue, 05 Nov 2024 19:47:18 +0000
Message-ID: <353759.rc1829917197@nixpkgs.nixlore.dev>
In-Reply-To: <353759.patch.12d623b9a897@nixpkgs.nixlore.dev>
References: <353759@nixpkgs.nixlore.dev> <353759.patch.12d623b9a897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353759#discussion_r1829917197
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
> @@ -51,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs configure
>    '';
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
> +

Can we try the following?

```
env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_C99_SOURCE";
```

Because what's happening here seems to be a Darwin specific problem; `vsnprintf` isn't defined unless `_C99_SOURCE` is: https://github.com/apple-open-source-mirror/Libc/blob/master/include/stdio.h#L390
