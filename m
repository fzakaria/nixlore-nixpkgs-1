From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Mon, 04 Dec 2023 08:25:31 +0000
Message-ID: <271379.rc1413519457@nixpkgs.nixlore.dev>
In-Reply-To: <271379.patch.fcab3fbd7127@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.patch.fcab3fbd7127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1413519457
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -25,17 +28,12 @@ stdenv.mkDerivation rec {
>  
>    requiredSystemFeatures = [ "big-parallel" ];
>  
> -  nativeBuildInputs = [ cmake ninja git pythonEnv ];
> +  nativeBuildInputs = [ cmake ninja git pythonEnv autoPatchelfHook ];
> +  buildInputs = [ circt-llvm ];

I noticed that the build log warns about missing z3 libraries, should we add `z3.dev` here?
