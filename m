From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catimg: fix compilation with gcc-14
Date: Sun, 29 Dec 2024 08:49:04 +0000
Message-ID: <369024.rc1899089097@nixpkgs.nixlore.dev>
In-Reply-To: <369024.patch.961b9e65e632@nixpkgs.nixlore.dev>
References: <369024@nixpkgs.nixlore.dev> <369024.patch.961b9e65e632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369024#discussion_r1899089097
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catimg/package.nix b/pkgs/by-name/ca/catimg/package.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake ];
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";

```suggestion
  env = lib.optionalAttrs (stdenv.hostPlatform.libc == "glibc") {
    CFLAGS = "-D_DEFAULT_SOURCE";
  };
```

https://github.com/posva/catimg/pull/71
