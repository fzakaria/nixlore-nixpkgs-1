From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Thu, 11 Jul 2024 12:54:30 +0000
Message-ID: <326249.rc1673968000@nixpkgs.nixlore.dev>
In-Reply-To: <326249.patch.1e07a3b40b57@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev> <326249.patch.1e07a3b40b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#discussion_r1673968000
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -762,7 +762,8 @@ stdenv.mkDerivation (finalAttrs: {
>    strictDeps = true;
>  
>    nativeBuildInputs = [ removeReferencesTo addDriverRunpath perl pkg-config texinfo yasm ]
> -  ++ optionals withCudaLLVM [ clang ];
> +  ++ optionals withCudaLLVM [ clang ]
> +  ++ (if versionOlder "5" then [ texinfo6 ] else [ texinfo ]);

```suggestion
  ++ (if versionOlder version "5" then [ texinfo6 ] else [ texinfo ]);
```
