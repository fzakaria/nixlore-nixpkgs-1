From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Mon, 23 Jun 2025 15:53:16 +0000
Message-ID: <416667.rc2161956291@nixpkgs.nixlore.dev>
In-Reply-To: <416667.patch.90da89f94f83@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev> <416667.patch.90da89f94f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#discussion_r2161956291
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
> @@ -81,15 +81,20 @@ stdenv.mkDerivation rec {
> [...]
> -      sha256 = "0ghzqb8qx2q8cffbvqzw19mivv7r5f16whplzhm7hdj0j2i6xf6s";
> +      hash = "sha256-2rhuopBANngq/PRCboIr+ewdawr8472cYwiLjtHCHz4=";
> +    })
> +    # Avoid hardeningDisable = [ "format" ]; - this patch is from the project's master branch and can be removed at the next version
> +    (fetchpatch {
> +      url = "https://cgit.git.savannah.gnu.org/cgit/mailutils.git/patch/?id=9379ec9e25ae6bdbd3d6f5ef9930ac2176d2efe7";
> +      hash = "sha256-00R1DLMDPsvz3R6UgRO1ZvgMNCiHYS3lfjqAC9VD+Y4=";
>      })

BTW  thanks a lot for fixing this one. It's way too easy for hardeningDisable/etc to end up being left around long after they're no longer necessary.
