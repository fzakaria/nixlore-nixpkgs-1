From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Tue, 30 Jul 2024 07:47:49 +0000
Message-ID: <317786.rc1696487687@nixpkgs.nixlore.dev>
In-Reply-To: <317786.rc1696021955@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev> <317786.rc1696021955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#discussion_r1696487687
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -11,6 +11,20 @@ let
> [...]
> +
> +  # Configure script expects tools from shadow but we are not actually using
> +  # them. Instead of patching the build scripts, just add fake executables
> +  # to native build inputs. These would fail the build if called from both POSIX
> +  # shell and via native exec system call (albeit for different reasons).
> +  # https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/configure.ac#L666-L675
> +  # https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/Makefile.am#L880-L898
> +  fakeShadow = runCommand "fake-shadow" { } ''

I don’t think `tpm2-tss` package runs `install-dirs` so we don’t even reach this warning. However, configure script fails if we don’t have shadow in PATH. Perhaps we can patch that instead and run autoreconfHook? 🤔
https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/configure.ac#L667-L675
