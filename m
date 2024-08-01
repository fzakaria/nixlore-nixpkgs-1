From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Thu, 01 Aug 2024 10:52:11 +0000
Message-ID: <317786.rc1699942573@nixpkgs.nixlore.dev>
In-Reply-To: <317786.rc1696021955@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev> <317786.rc1696021955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#discussion_r1699942573
X-GitHub-Login: numinit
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

Easier to fake:

https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/configure.ac#L661

Just create a noop `systemd-sysusers` script on Linux that does nothing, and it'll use that instead of shadow.
