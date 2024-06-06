From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce 10.13 xnu
Date: Thu, 06 Jun 2024 00:51:29 +0000
Message-ID: <273016.rc1628597684@nixpkgs.nixlore.dev>
In-Reply-To: <273016.rc1627127989@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev> <273016.rc1627127989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016#discussion_r1628597684
X-GitHub-Login: paparodeo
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

i don't i just stumbled on it. it seems like it is related to the flag `-stdlib=xxx`. when `-stdlib=libstdc++` no translation is made. `-stdlib=libc++`  then `-lstdc++ -> -lc++`. and perhaps the default is `-stdlib=platform` and for darwin seems to be `libc++`.
