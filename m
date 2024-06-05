From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce 10.13 xnu
Date: Wed, 05 Jun 2024 19:46:22 +0000
Message-ID: <273016.rc1628352749@nixpkgs.nixlore.dev>
In-Reply-To: <273016.rc1627127989@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev> <273016.rc1627127989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016#discussion_r1628352749
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
> @@ -0,0 +1,165 @@
> [...]
> +    substituteInPlace makedefs/MakeInc.top \
> +      --replace-fail "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
> +
> +    substituteInPlace libkern/kxld/Makefile \
> +      --replace-fail "-Werror " ""
> +
> +    substituteInPlace SETUP/kextsymboltool/Makefile \
> +      --replace-fail "-lstdc++" "-lc++ -lc++abi"

It still builds without the substitute but I can't find documentation on this. Do you know where to find some?
