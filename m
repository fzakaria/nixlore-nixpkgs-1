From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Relax replace-fail in tests
Date: Sat, 21 Dec 2024 23:04:28 +0000
Message-ID: <366358.rc1894700260@nixpkgs.nixlore.dev>
In-Reply-To: <366358.rc1894696263@nixpkgs.nixlore.dev>
References: <366358@nixpkgs.nixlore.dev> <366358.rc1894696263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366358#discussion_r1894700260
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -307,8 +307,8 @@ stdenv.mkDerivation (finalAttrs: {
>        ; do
>        echo "PATCH: $f"
>        substituteInPlace $f \
> -        --replace-fail 'Starting llvm::' 'Starting {{.*}}' \

Oh, I had missed that this was only for 12. I'm easy either way with keeping this as (after "-quiet") is or discarding it. Given that it is legacy and no more harmful than it was before the switchover to replace-fail, I'm inclined to not expend too much more effort in this area other than to make it work. I'd appreciate if you're doing a build anyway to see what is going on if you can fix this PR up or make your own as you find easier.
