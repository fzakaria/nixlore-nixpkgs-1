From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Tue, 05 Dec 2023 05:40:50 +0000
Message-ID: <271379.rc1414906443@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1414755088@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1414755088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1414906443
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = circt.pname + "-llvm";
> +  version = circt.version;
> +  src = circt.src + /llvm;
> +
> +  requiredSystemFeatures = [ "big-parallel" ];
> +
> +  nativeBuildInputs = [ cmake ninja git pythonEnv ];

python3 seems to be required, but it does not need psutil.
