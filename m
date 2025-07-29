From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: Only force ELFv2 on ppc64 when the platform settings aggree
Date: Tue, 29 Jul 2025 10:40:47 +0000
Message-ID: <422007.rc2239358983@nixpkgs.nixlore.dev>
In-Reply-To: <422007.rc2236204826@nixpkgs.nixlore.dev>
References: <422007@nixpkgs.nixlore.dev> <422007.rc2236204826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422007#discussion_r2239358983
X-GitHub-Login: flokli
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

We usually don't do conditional patches, because they end up breaking easily without being noticed during regular package bumps.

We're less strict for more "exotic" targets/platforms, see this example: https://github.com/NixOS/nixpkgs/blob/349024c9290e435bc2f682628814eb5beff384f2/pkgs/os-specific/linux/systemd/default.nix#L257

I think it's fine to pull it in conditionally, cause power64 is also somewhat niche, but I strongly recommend to start upstreaming this in a more generic fashion to avoid this breaking in the future.
