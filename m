From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: Use Nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 12:14:16 +0000
Message-ID: <317030.rc1625893931@nixpkgs.nixlore.dev>
In-Reply-To: <317030.patch.d38bc8b64c1a@nixpkgs.nixlore.dev>
References: <317030@nixpkgs.nixlore.dev> <317030.patch.d38bc8b64c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317030#discussion_r1625893931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -65,19 +66,21 @@ stdenv.mkDerivation {
> [...]
>        "26f0e7b2"
>        "sha256-dVzXBi/oSV9vYgU85mRFHBKuZdup+1x1BipJX74ED7E=")
> +    (fetchpatch {
> +      # Fixes build with "modern" gnu-efi
> +      # https://github.com/samueldr/syslinux/commit/68defee52f4eba82eefaeea17f21c7498448dd6b
> +      url = "https://github.com/samueldr/syslinux/commit/68defee52f4eba82eefaeea17f21c7498448dd6b.patch";
> +      hash = "sha256-5xIqM8Gq8D86HL1i7fBTHRB/ZR2XtCz5VsT4bI5vneo=";
> +    })

tbh we would have been probably better off to just vendor that tiny patch to not rely on your repo 😅
