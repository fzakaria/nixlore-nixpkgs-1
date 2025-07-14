From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Mon, 14 Jul 2025 10:04:35 +0000
Message-ID: <421280.rc2204440293@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2202493069@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2202493069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2204440293
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -59,6 +59,10 @@ stdenv.mkDerivation rec {
>      # Heap buffer overflow that's been here since coreutils 7.2 in 2009:
>      # https://www.openwall.com/lists/oss-security/2025/05/27/2
>      ./CVE-2025-5278.patch
> +
> +    # Fixes test-float-h failure on ppc64 with C23
> +    # https://lists.gnu.org/archive/html/bug-gnulib/2025-07/msg00021.html
> +    ./gnulib-float-h-tests-port-to-C23-PowerPC-GCC.patch

Added information about which commits are squashed together, and which adjustments were necessary, to the header of each patch file, and a comment in the Nix code with a brief summary + "see header".
