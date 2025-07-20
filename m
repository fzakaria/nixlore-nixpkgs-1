From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibfdt: Use the correct Python for tests
Date: Sun, 20 Jul 2025 11:08:35 +0000
Message-ID: <423299.rc2217766030@nixpkgs.nixlore.dev>
In-Reply-To: <423299.patch.fa417fe3f70b@nixpkgs.nixlore.dev>
References: <423299@nixpkgs.nixlore.dev> <423299.patch.fa417fe3f70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423299#discussion_r2217766030
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/dgibson/dtc/commit/ce1d8588880aecd7af264e422a16a8b33617cef7.patch";
>        hash = "sha256-t1CxKnbCXUArtVcniAIdNvahOGXPbYhPCZiTynGLvfo=";
>      })
> +    # Make Meson use our Python version, not the one it was built with itself
> +    ./python-path.patch

Use `replaceVars` directly should be preferred rather than correcting it after applying the patch.
