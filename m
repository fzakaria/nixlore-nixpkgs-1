From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 10:42:42 +0000
Message-ID: <307880.rc1676804885@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676804885
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/0004-Use-nixpkgs-clang-with-the-assembler-driver.patch b/pkgs/by-name/cc/cctools/0004-Use-nixpkgs-clang-with-the-assembler-driver.patch
> @@ -0,0 +1,57 @@
> [...]
> + 	/*
> + 	 * Process the assembler flags exactly like the assembler would (except
> + 	 * let the assembler complain about multiple flags, bad combinations of
> +@@ -362,6 +346,8 @@ char **envp)
> + 		exit(1);
> + 	}
> +
> ++	prefix = "@gas@/bin/"; /* `libexec` is found relative to the assembler driver’s path. */

Why do we want GNU as here rather than LLVM as?
