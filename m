From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 21:49:11 +0000
Message-ID: <307880.rc1676955295@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1676804885@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1676804885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676955295
X-GitHub-Login: reckenrode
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

The `as` driver uses the clang integrated assembler by default, but the GNU assembler can be requested using `-Q`. If execution has gotten to this point, `-Q` was specified to request the GNU assembler. The prefix is changed to the `gas` output, so the driver can do its logic to locate the GNU assembler for the specified architecture.

https://github.com/apple-oss-distributions/cctools/blob/7a5450708479bbff61527d5e0c32a3f7b7e4c1d0/as/driver.c#L287-L291
