From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Net-FreeDB perl module: fix building with newer perl versions
Date: Fri, 28 Feb 2025 21:27:43 +0000
Message-ID: <371549.rc1976027753@nixpkgs.nixlore.dev>
In-Reply-To: <371549.patch.5e876a421800@nixpkgs.nixlore.dev>
References: <371549@nixpkgs.nixlore.dev> <371549.patch.5e876a421800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371549#discussion_r1976027753
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18842,6 +18842,13 @@ with self; {
>      };
>      buildInputs = [ TestDeep TestDifferences TestException TestMost TestWarn ];
>      propagatedBuildInputs = [ CDDBFile Moo ];
> +    patches = [
> +      # https://rt.cpan.org/Public/Bug/Display.html?id=152242
> +      (fetchpatch2 {
> +        url = "https://sources.debian.org/data/main/libn/libnet-freedb-perl/0.10-5/debian/patches/implicit-function-declaration.patch";
> +        sha256 = "0lp7brxck5azlcsf3hir599cajygvx57vvqvjgcbadg7jk17y1fk";

```suggestion
        hash = "sha256-oIfJuLzTm0JLzAUvP1mcGCm6oWGpcLWDPqHN/4pKC9Q=";
```
