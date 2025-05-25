From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Sun, 25 May 2025 11:49:37 +0000
Message-ID: <399014.rc2106176421@nixpkgs.nixlore.dev>
In-Reply-To: <399014.rc2094086606@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev> <399014.rc2094086606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#discussion_r2106176421
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -767,8 +767,12 @@ stdenvNoCC.mkDerivation {
>        export hardening_unsupported_flags="${concatStringsSep " " ccHardeningUnsupportedFlags}"
>      ''
>  
> +    + optionalString (!targetPlatform.isx86_32) ''

The reasoning, yes. AArch32 has 16 GP registers (same as x86-64) while x86-32 only has 8. But RISC archs typically have more GP registers by design afaik.

If we're wrong, the cost of fixing this is relatively low as hydra builds nixpkgs+nixos only for x86_64+AArch64(-darwin) IIUC.
