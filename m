From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Mon, 29 Jul 2024 14:10:33 +0000
Message-ID: <307683.rc1695311535@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1695311535
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +let
> +  csh = runCommand "csh" { } ''
> +    mkdir -p $out/bin
> +    ln -s ${lib.getExe tcsh} $out/bin/csh
> +  '';
> +in
> +stdenv.mkDerivation (self: {

ℹ️  I've come across more packages using `finalsAttrs` instead of `self` here. Feel free to leave as is, since this might be more a matter of opinion and I cannot quote an official guideline or recommendation... 🙂
