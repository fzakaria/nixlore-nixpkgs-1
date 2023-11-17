From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skhd: silence implicit-function-declaration warning on Darwin
Date: Fri, 17 Nov 2023 13:57:14 +0000
Message-ID: <268071.rc1397353664@nixpkgs.nixlore.dev>
In-Reply-To: <268071.patch.740d990ce774@nixpkgs.nixlore.dev>
References: <268071@nixpkgs.nixlore.dev> <268071.patch.740d990ce774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268071#discussion_r1397353664
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/skhd/default.nix b/pkgs/os-specific/darwin/skhd/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "BUILD_PATH=$(out)/bin"
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-error=implicit-function-declaration";

No need to use `lib.optionalString` in a darwin-only package, I guess.

```suggestion
  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
```
