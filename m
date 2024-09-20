From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Fri, 20 Sep 2024 09:23:30 +0000
Message-ID: <343001.rc1768279903@nixpkgs.nixlore.dev>
In-Reply-To: <343001.rc1768170523@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.rc1768170523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1768279903
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +          fd "kern/*.c" --strip-cwd-prefix -x clang -D__TARGET_ARCH_arm64 \
> +             -O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
> +             -I ./kern -I ./kern/bpf/arm64 \
> +             -target bpfel -c {} -o ./user/bytecode/{/.}_core.o \
> +             -fno-ident -fdebug-compilation-dir . -g \
> +             -MD -MP
> +        ''
> +    )

Upstream's makefile is too stupid that requires unnecessary tool like bpftool and git.
