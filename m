From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: Only force ELFv2 on ppc64 when the platform settings aggree
Date: Mon, 28 Jul 2025 12:32:28 +0000
Message-ID: <422007.rc2236218606@nixpkgs.nixlore.dev>
In-Reply-To: <422007.rc2236204826@nixpkgs.nixlore.dev>
References: <422007@nixpkgs.nixlore.dev> <422007.rc2236204826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422007#discussion_r2236218606
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
> @@ -23,17 +23,19 @@ stdenv.mkDerivation rec {
> [...]
> -    })
>      # Fix for static builds, will likely be removable on the next release
>      (fetchpatch {
>        url = "https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/patch/?id=daa29443819d3045338792b5ba950ed90e79d7a5";
>        hash = "sha256-Nq5HIcLY6KSvvrs2sbfE/vovMbleJYElHW9AVRU5rSA=";
>      })
>    ]
> +  ++ lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isAbiElfv2) [

With this patch file? Yes, because it breaks building for ELFv1 (which, eventually, I'm planning to make our default ABI on powerpc64, because it's less effort to get it to work properly). Doing this in a way that supports both ABI would require a custom patch, because upstream currently doesn't support different flags for different ABI targets.
