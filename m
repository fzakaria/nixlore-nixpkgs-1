From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Mon, 29 Jul 2024 22:08:14 +0000
Message-ID: <317786.rc1696021955@nixpkgs.nixlore.dev>
In-Reply-To: <317786.patch.79581b82793b@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev> <317786.patch.79581b82793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#discussion_r1696021955
X-GitHub-Login: jtojnar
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

Looks to me like it will just [fail with a warning](https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/Makefile.am#L988), which we should be able to safely ignore. So we should just be able to remove shadow altogether. Maybe also patch the warning out to be explicit and avoid the noise.

Or maybe even better, switch to sysusers.d.
