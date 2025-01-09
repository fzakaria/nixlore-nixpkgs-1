From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Net-FreeDB perl module: fix building with newer perl versions
Date: Thu, 09 Jan 2025 10:52:34 +0000
Message-ID: <371549.rc1908546130@nixpkgs.nixlore.dev>
In-Reply-To: <371549.patch.5e876a421800@nixpkgs.nixlore.dev>
References: <371549@nixpkgs.nixlore.dev> <371549.patch.5e876a421800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371549#discussion_r1908546130
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18833,6 +18833,13 @@ with self; {
>      };
>      buildInputs = [ TestDeep TestDifferences TestException TestMost TestWarn ];
>      propagatedBuildInputs = [ CDDBFile Moo ];
> +    patches = [
> +      # https://rt.cpan.org/Public/Bug/Display.html?id=152242
> +      (fetchpatch2 {
> +        url = "https://salsa.debian.org/perl-team/modules/packages/libnet-freedb-perl/raw/master/debian/patches/implicit-function-declaration.patch";

This patch URL is unstable:
```
┃ error: hash mismatch in fixed-output derivation '/nix/store/vjpscs415gsschikixzyxrcc75q0vkkp-implicit-function-declaration.patch.drv':
┃         likely URL: https://salsa.debian.org/perl-team/modules/packages/libnet-freedb-perl/raw/master/debian/patches/implicit-function-declaration.pat…
┃          specified: sha256-0wV/wpTnNbXYkxvvfUrfz0vFUio5wuE0o1+VyXpe51I=
┃             got:    sha256-oIfJuLzTm0JLzAUvP1mcGCm6oWGpcLWDPqHN/4pKC9Q=
```
