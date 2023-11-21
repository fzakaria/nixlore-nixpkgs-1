From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix `otool` and `install_name_tool` paths not set in settings
Date: Tue, 21 Nov 2023 17:02:02 +0000
Message-ID: <268960.rc1400905835@nixpkgs.nixlore.dev>
In-Reply-To: <268960.rc1400797887@nixpkgs.nixlore.dev>
References: <268960@nixpkgs.nixlore.dev> <268960.rc1400797887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268960#discussion_r1400905835
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -477,6 +477,11 @@ stdenv.mkDerivation ({
>    preInstall = ''
>      pushd _build/bindist/*
>  
> +    # the bindist configure script uses different env variables than the GHC configure script
> +    # see https://github.com/NixOS/nixpkgs/issues/267250

Done, opened a new issue upstream: https://gitlab.haskell.org/ghc/ghc/-/issues/24211
