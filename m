From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: disable tesseract support
Date: Thu, 16 Jan 2025 20:18:52 +0000
Message-ID: <369368.rc1919149315@nixpkgs.nixlore.dev>
In-Reply-To: <369368.patch.3ecfcd5d988a@nixpkgs.nixlore.dev>
References: <369368@nixpkgs.nixlore.dev> <369368.patch.3ecfcd5d988a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369368#discussion_r1919149315
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
> @@ -25,8 +25,9 @@
>    # Tesseract support is currently broken
>    # See: https://github.com/NixOS/nixpkgs/issues/368349
>    enableTesseract ? false,
> -  leptonica,
>    tesseract5,
> +  enableLeptonica ? false,

Does this mean `leptonica` should actually stay disabled instead, or is this a typo?

I'm asking, because I don't know anything about those dependencies.

Also the commit message still says that we're re-enabling it.
