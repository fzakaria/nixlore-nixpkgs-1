From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qwerty-fr: init at 0.7.3
Date: Sat, 25 May 2024 02:08:06 +0000
Message-ID: <313260.rc1614243687@nixpkgs.nixlore.dev>
In-Reply-To: <313260.patch.bf0c89562b79@nixpkgs.nixlore.dev>
References: <313260@nixpkgs.nixlore.dev> <313260.patch.bf0c89562b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313260#discussion_r1614243687
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwerty-fr/package.nix b/pkgs/by-name/qw/qwerty-fr/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qwerty-fr";
> +  version = "0.7.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/qwerty-fr/qwerty-fr/releases/download/v${version}/qwerty-fr_${version}_linux.zip";

Use the [`stdenv.mkDerivation (finalAttrs: { })`](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) pattern to access `version` in the src fetcher, instead of a recursive attrset
