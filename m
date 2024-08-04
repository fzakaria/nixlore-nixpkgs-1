From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix building with llvm
Date: Sun, 04 Aug 2024 12:42:25 +0000
Message-ID: <330785.rc1703179372@nixpkgs.nixlore.dev>
In-Reply-To: <330785.rc1702545065@nixpkgs.nixlore.dev>
References: <330785@nixpkgs.nixlore.dev> <330785.rc1702545065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330785#discussion_r1703179372
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -275,7 +276,7 @@ in stdenv.mkDerivation {
>      python3Packages.mako
>      python3Packages.ply
>      jdupes
> -    glslang
> +    (lib.getBin glslang)

I just want a comment in the code that explains why we must use `getBin` here so that anyone not familiar reading this does not need to research these details in order to understand what's going on.
