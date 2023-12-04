From: "sequencer" <sequencer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Mon, 04 Dec 2023 08:33:15 +0000
Message-ID: <271379.rc1413527340@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1413519457@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1413519457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1413527340
X-GitHub-Login: sequencer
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

Current circt only depends on z3 for lec, but it personally think there are no user to it.
And Z3 releasing is pretty awkward…
How about leaving it without z3 until there are someone really request it?
