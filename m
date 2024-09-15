From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: Fix AVIF/HEIC support
Date: Sun, 15 Sep 2024 20:23:31 +0000
Message-ID: <341914.rc1760316192@nixpkgs.nixlore.dev>
In-Reply-To: <341914.rc1760209975@nixpkgs.nixlore.dev>
References: <341914@nixpkgs.nixlore.dev> <341914.rc1760209975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341914#discussion_r1760316192
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -85,6 +94,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      gettext
>      makeWrapper
>      gtk-doc
> +    libxslt

Not entirely sure what you mean, the source is the gimp tarball. I tried building it as well without `xsltproc` and it did not work. The tarball seems to come with pre-generated `xml` files under `./menus`, but when we add AVIF/HEIC, those (some?) must be regenerated. 

I will split the PR into two commits, but it does seem that `xsltproc` is required. I couldn't follow the Makefile completely, so I am not sure.
