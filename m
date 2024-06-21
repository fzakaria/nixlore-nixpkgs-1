From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce 10.13 xnu
Date: Fri, 21 Jun 2024 09:36:56 +0000
Message-ID: <273016.rc1648693574@nixpkgs.nixlore.dev>
In-Reply-To: <273016.rc1644809990@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev> <273016.rc1644809990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016#discussion_r1648693574
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    substituteInPlace makedefs/MakeInc.def \
> +      --replace-fail "-c -S -m" "-c -m"
> +
> +    substituteInPlace makedefs/MakeInc.top \
> +      --replace-fail "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
> +
> +    substituteInPlace libsyscall/xcodescripts/mach_install_mig.sh \

Is the XNU source build even used on aarch64-darwin though? It shouldn't be.

And even so, the proper fix here would be to disable those flags for this invocation, "*really* needs to be a 32-bit arch" doesn't sound to me like "it'll work fine even with arm64."
