From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: move gawkbug to gawkInteractive
Date: Wed, 14 Aug 2024 12:25:42 +0000
Message-ID: <314720.rc1716833127@nixpkgs.nixlore.dev>
In-Reply-To: <314720.patch.f0e142a4cde8@nixpkgs.nixlore.dev>
References: <314720@nixpkgs.nixlore.dev> <314720.patch.f0e142a4cde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314720#discussion_r1716833127
X-GitHub-Login: SuperSandro2000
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

Also FYI: we don't need -- here because $out always starts with a slash.
