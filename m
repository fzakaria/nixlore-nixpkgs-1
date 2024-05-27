From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Llvm cleanup
Date: Mon, 27 May 2024 22:02:25 +0000
Message-ID: <315170.rc1616409529@nixpkgs.nixlore.dev>
In-Reply-To: <315170.rc1616345727@nixpkgs.nixlore.dev>
References: <315170@nixpkgs.nixlore.dev> <315170.rc1616345727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315170#discussion_r1616409529
X-GitHub-Login: rrbutani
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

Same reasoning as in the [trivial builders](https://github.com/NixOS/nixpkgs/blob/2ab53fad627302ae55a11548f85e5a653b42136d/pkgs/build-support/trivial-builders/default.nix), I believe: building the derivation is cheap enough (we're just making symlinks) that dispatching it to a remote machine is likely to be slower (extra I/O).
