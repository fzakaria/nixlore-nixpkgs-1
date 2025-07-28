From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: Only force ELFv2 on ppc64 when the platform settings aggree
Date: Mon, 28 Jul 2025 12:28:46 +0000
Message-ID: <422007.rc2236204826@nixpkgs.nixlore.dev>
In-Reply-To: <422007.patch.196eb5312974@nixpkgs.nixlore.dev>
References: <422007@nixpkgs.nixlore.dev> <422007.patch.196eb5312974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422007#discussion_r2236204826
X-GitHub-Login: SuperSandro2000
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

Do we need to make the patch optional? The next person updating the package might easily miss this to the disadvantage of powerpc users.
