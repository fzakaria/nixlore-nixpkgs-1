From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Mon, 09 Dec 2024 10:46:54 +0000
Message-ID: <359602.rc1875762662@nixpkgs.nixlore.dev>
In-Reply-To: <359602.patch.2cc0985f29da@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev> <359602.patch.2cc0985f29da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#discussion_r1875762662
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
> @@ -90,6 +104,52 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    wrapProgram $terms/bin/taler-terms-generator \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          ghostscript_headless
> +          gnumake
> +          groff
> +          pandoc
> +          sphinx

needs `taler-config`, so we might have to make this into a separate package (or drop it outright).
