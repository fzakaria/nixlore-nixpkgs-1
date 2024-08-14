From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: move gawkbug to gawkInteractive
Date: Wed, 14 Aug 2024 13:30:52 +0000
Message-ID: <314720.rc1716934611@nixpkgs.nixlore.dev>
In-Reply-To: <314720.rc1716833127@nixpkgs.nixlore.dev>
References: <314720@nixpkgs.nixlore.dev> <314720.rc1716833127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314720#discussion_r1716934611
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
> @@ -57,7 +68,12 @@ stdenv.mkDerivation rec {
> [...]
>    inherit doCheck;
>  
> -  postInstall = ''
> +  postInstall = (if interactive then ''
> +    remove-references-to -t "$NIX_CC" -- "$out"/bin/gawkbug
> +    patchShebangs --host -- "$out"/bin/gawkbug
> +  '' else ''
> +    rm -- "$out"/bin/gawkbug

Fixed.

Note: I don’t think that’s documented in either Nix or Nixpkgs (i.e. that output paths are guaranteed to be absolute paths)…
