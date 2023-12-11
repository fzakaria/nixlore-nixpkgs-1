From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Mon, 11 Dec 2023 03:44:00 +0000
Message-ID: <271379.rc1421915247@nixpkgs.nixlore.dev>
In-Reply-To: <271379.rc1421776743@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.rc1421776743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1421915247
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -0,0 +1,57 @@
> [...]
> +, ninja
> +, circt
> +, llvm
> +, python3
> +}: stdenv.mkDerivation {
> +  pname = circt.pname + "-llvm";
> +  version = circt.version;
> +  src = circt.src + /llvm;

Less copies sounds good. I'll fix it.
