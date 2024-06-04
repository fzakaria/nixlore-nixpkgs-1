From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: use nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 20:30:22 +0000
Message-ID: <317169.rc1626569596@nixpkgs.nixlore.dev>
In-Reply-To: <317169.patch.19453d29fcbd@nixpkgs.nixlore.dev>
References: <317169@nixpkgs.nixlore.dev> <317169.patch.19453d29fcbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317169#discussion_r1626569596
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -65,6 +67,8 @@ stdenv.mkDerivation {
>        "0018-prevent-pow-optimization.patch"
>        "26f0e7b2"
>        "sha256-dVzXBi/oSV9vYgU85mRFHBKuZdup+1x1BipJX74ED7E=")
> +    # Fixes build with "modern" gnu-efi
> +    ./import-efisetjmp.patch

The parent of the fix was already `b404870`

 - https://github.com/samueldr/syslinux/commit/68defee52f4eba82eefaeea17f21c7498448dd6b

Aren't we supposed to prefer `fetchpatch` to dumping patches in Nixpkgs? (TBF I don't know what is the current recommended way to handle this, if there is any...)
