From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Mon, 11 Dec 2023 04:01:29 +0000
Message-ID: <271379.rc1421921544@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1421776865@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1421776865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1421921544
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = circt.version;
> +  src = circt.src + /llvm;
> +
> +  requiredSystemFeatures = [ "big-parallel" ];
> +
> +  nativeBuildInputs = [ cmake ninja python3 ];
> +
> +  cmakeDir = "../llvm";

`sourceRoot` seems to be frowned upon. Since it depends on some internal behaviors of nix (like naming the source folder `source`) and also affected by some other issues that I cannot remember. `cd` is more predictable and reliable.
