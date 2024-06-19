From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clean up cross bootstrapping
Date: Wed, 19 Jun 2024 06:45:44 +0000
Message-ID: <320852.rc1645497107@nixpkgs.nixlore.dev>
In-Reply-To: <320852.patch.51f1ecaa59a3@nixpkgs.nixlore.dev>
References: <320852@nixpkgs.nixlore.dev> <320852.patch.51f1ecaa59a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320852#discussion_r1645497107
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
> @@ -91,6 +88,9 @@ lib.makeOverridable (
>      // lib.optionalAttrs stdenv'.hasCC {
>        # TODO should CC wrapper set this?
>        CPP = "${stdenv'.cc.targetPrefix}cpp";
> +
> +      # Since STRIP below is the flag

The "below" here refers to makeFlags, should be changed now that it's not adjacent
