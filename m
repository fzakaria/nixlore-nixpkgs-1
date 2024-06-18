From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] perlPackages.{DBDODBC,GeometryAffineTransform,LogReport,MarpaR2,StringPrint,TermReadLinePerl,XMLCompile} init
Date: Tue, 18 Jun 2024 16:26:37 +0000
Message-ID: <286549.rc1644753269@nixpkgs.nixlore.dev>
In-Reply-To: <286549.patch.a5edb9c7e304@nixpkgs.nixlore.dev>
References: <286549@nixpkgs.nixlore.dev> <286549.patch.a5edb9c7e304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286549#discussion_r1644753269
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7171,6 +7171,22 @@ with self; {
> [...]
>    };
>  
> +  DBDODBC = buildPerlPackage {
> +    pname = "DBD-ODBC";
> +    version = "1.61";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/M/MJ/MJEVANS/DBD-ODBC-1.61.tar.gz";
> +      sha256 = "96def438c9610d72d0e24d007ea0eacd0059b5203c17eadb623bdea22fa9f40a";

please use the hash = 'sha-...' format. you can use lib.fakeHash to find the proper one or use `nix hash to-sri --type sha256 <hash>` to convert it.
