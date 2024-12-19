From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:39:22 +0000
Message-ID: <354137.rc1891450727@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.85dd4c2a0385@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.85dd4c2a0385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891450727
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/default.nix b/pkgs/os-specific/windows/cygwin/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +  configureFlags = [
> +    "--disable-shared"
> +    "--disable-doc"
> +    "--enable-static"
> +    "--disable-dumper"
> +    "--with-cross-bootstrap"
> +    "ac_cv_prog_CC=gcc"

Why?  This looks like it's hardcoding an assumption that the compiler is GCC.
