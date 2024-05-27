From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Llvm cleanup
Date: Mon, 27 May 2024 22:19:44 +0000
Message-ID: <315170.rc1616414100@nixpkgs.nixlore.dev>
In-Reply-To: <315170.rc1616345727@nixpkgs.nixlore.dev>
References: <315170@nixpkgs.nixlore.dev> <315170.rc1616345727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315170#discussion_r1616414100
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
> @@ -1,49 +1,62 @@
> [...]
> -    for prog in ${lld}/bin/*; do
> -      ln -s $prog $out/bin/${targetPrefix}$(basename $prog)
> -    done
> -    for prog in ${llvm}/bin/*; do
> -      ln -sf $prog $out/bin/${targetPrefix}$(basename $prog)
> -    done
> +  {
> +    preferLocalBuild = true;

Oh, wouldn't it be better to use `runCommandLocal` instead of `runCommand` with this attribute applies?
