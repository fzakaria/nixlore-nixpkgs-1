From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.10.0 -> 1.11.4
Date: Mon, 31 Mar 2025 02:22:44 +0000
Message-ID: <383013.rc2020342514@nixpkgs.nixlore.dev>
In-Reply-To: <383013.rc2019990028@nixpkgs.nixlore.dev>
References: <383013@nixpkgs.nixlore.dev> <383013.rc2019990028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383013#discussion_r2020342514
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -5103,7 +5107,17 @@ let
> [...]
> +        # The adapter is meant to be compiled with clang++,
> +        # based on the provided CMake toolchain files.
> +        # <https://github.com/vadimcn/codelldb/tree/master/cmake>
> +        rustPlatform = makeRustPlatform {
> +          stdenv = libcxxStdenv;
> +          inherit cargo rustc;
> +        };
> +        stdenv = libcxxStdenv;

In `pkgs/top-level/all-packages.nix`, `libcxxStdenv` is defined as:

```nix
libcxxStdenv = if stdenv.hostPlatform.isDarwin then stdenv else lowPrio llvmPackages.libcxxStdenv;
```

i.e. the value is _not_ `llvmPackages.libcxxStdenv` on macOS. However, my understanding is that `stdenv` on macOS uses the OS's native toolchain, which is based on LLVM, so the only difference is that `llvmPackages.libcxxStdenv` is provided by Nixpkgs while `libcxxStdenv` is provided by the OS.

That said, I see that other packages use `llvmPackages.libcxxStdenv` rather than `libcxxStdenv`, so I'll change it here as well.
