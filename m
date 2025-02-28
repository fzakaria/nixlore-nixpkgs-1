From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Fri, 28 Feb 2025 19:12:14 +0000
Message-ID: <385859.rc1975900087@nixpkgs.nixlore.dev>
In-Reply-To: <385859.patch.527713c1dbac@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev> <385859.patch.527713c1dbac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859#discussion_r1975900087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -242,16 +244,20 @@ let
> [...]
> +          # and allows splitting them cleanly.
> +          CFLAGS =
> +            "-fdata-sections -ffunction-sections"
> +            + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections");
> +        }
> +        // lib.optionalAttrs perlSupport { PERL = "${perl}/bin/perl"; }
> +        // lib.optionalAttrs pythonSupport { PYTHON = "${python3}/bin/python"; }
> +        // lib.optionalAttrs tclSupport { TCLSH = "${tcl}/bin/tclsh"; };

```suggestion
        // lib.optionalAttrs perlSupport { PERL = lib.getBin perl; }
        // lib.optionalAttrs pythonSupport { PYTHON = lib.getBin python3; }
        // lib.optionalAttrs tclSupport { TCLSH = lib.getBin tcl; };
```
