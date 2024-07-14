From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.bolt: init at 19.0.0-unstable-2024-07-08
Date: Sun, 14 Jul 2024 01:48:47 +0000
Message-ID: <326240.rc1676992487@nixpkgs.nixlore.dev>
In-Reply-To: <326240.rc1676792443@nixpkgs.nixlore.dev>
References: <326240@nixpkgs.nixlore.dev> <326240.rc1676792443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326240#discussion_r1676992487
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postPatch = ''
> +    cd bolt
> +  '';
> +
> +  outputs = [
> +    "out"
> +    "lib"

> I see only `.a` archive files in the lib directory. I think these should live in the `dev` output rather than the `lib` output, otherwise they end up being depended on by the `bin` (in this case `out`) output via $out/nix-support/propagated-build-inputs even though they're not needed.

Yeah, I agree. Only got this PR to a buildable state, now we can make these kinds of fine adjustments :smile_cat:.
