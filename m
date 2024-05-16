From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 16 May 2024 20:42:27 +0000
Message-ID: <311836.rc1604004936@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1604004936
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = builtins.toString [
> +    "-B${csu}/lib"
> +    "-Wno-error"
> +  ];
> +
> +  # Suppress lld >= 16 undefined version errors
> +  # https://github.com/freebsd/freebsd-src/commit/2ba84b4bcdd6012e8cfbf8a0d060a4438623a638
> +  env.NIX_LDFLAGS = lib.optionalString (stdenv.targetPlatform.linker == "lld") "--undefined-version";

Apologies if I'm missing something; should this be `hostPlatform`?
