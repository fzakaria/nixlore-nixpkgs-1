From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] connectome-workbench, mni_autoreg, n3, niftyreg, niftyseg: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 17:51:50 +0000
Message-ID: <601193.rc4899783796@nixpkgs.nixlore.dev>
In-Reply-To: <601193.patch.ea130bc80f99@nixpkgs.nixlore.dev>
References: <601193@nixpkgs.nixlore.dev> <601193.patch.ea130bc80f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601193#discussion_r4899783796
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niftyseg/package.nix b/pkgs/by-name/ni/niftyseg/package.nix
> @@ -18,8 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [
> +    bashNonInteractive # Shebang of LoAd_brainonly.sh

nit: this comment regarding use of bashNonInteractive is not really necessary and not the norm in nixpkgs
