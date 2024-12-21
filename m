From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Relax replace-fail in tests
Date: Sat, 21 Dec 2024 22:24:17 +0000
Message-ID: <366358.rc1894696263@nixpkgs.nixlore.dev>
In-Reply-To: <366358.patch.002b5ce885c6@nixpkgs.nixlore.dev>
References: <366358@nixpkgs.nixlore.dev> <366358.patch.002b5ce885c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366358#discussion_r1894696263
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -307,8 +307,8 @@ stdenv.mkDerivation (finalAttrs: {
>        ; do
>        echo "PATCH: $f"
>        substituteInPlace $f \
> -        --replace-fail 'Starting llvm::' 'Starting {{.*}}' \

Since this is only applicable to version 12 (see line 292) shouldn't we just remove the lines where version 12 doesn't have the string?

I need to do a build to see what they are, but 12 is the oldest version of clang/llvm in nixpkgs now.
