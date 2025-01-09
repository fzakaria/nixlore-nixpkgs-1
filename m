From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Net-FreeDB perl module: fix building with newer perl versions
Date: Thu, 09 Jan 2025 16:11:52 +0000
Message-ID: <371549.rc1909099407@nixpkgs.nixlore.dev>
In-Reply-To: <371549.rc1908546130@nixpkgs.nixlore.dev>
References: <371549@nixpkgs.nixlore.dev> <371549.rc1908546130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371549#discussion_r1909099407
X-GitHub-Login: dasj19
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

Sorry.. did not realize that.

I think this is a better source: https://sources.debian.org/data/main/libn/libnet-freedb-perl/0.10-5/debian/patches/implicit-function-declaration.patch as similar source is used in other pearl packages within this file.
