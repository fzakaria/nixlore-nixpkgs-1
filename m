From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:39:49 +0000
Message-ID: <354137.rc1891452202@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.573c420de7c4@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.573c420de7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891452202
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
> @@ -33,6 +33,22 @@ stdenv.mkDerivation {
> [...]
> +    ln -fs w32api/libgdi32.a .
> +    ln -fs w32api/libcomdlg32.a .
> +    ln -fs w32api/libntdll.a .
> +    ln -fs w32api/libnetapi32.a .
> +    ln -fs w32api/libpsapi.a .
> +    ln -fs w32api/libuserenv.a .
> +    ln -fs w32api/libnetapi32.a .
> +    ln -fs w32api/libdbghelp.a .

Would w32api/*.a be wrong?

Changing directory without changing back at the end also makes me worry about fixupPhase not working.
