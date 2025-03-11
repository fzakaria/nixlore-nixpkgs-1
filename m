From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Tue, 11 Mar 2025 16:13:55 +0000
Message-ID: <385859.rc1989661230@nixpkgs.nixlore.dev>
In-Reply-To: <385859.rc1989048637@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev> <385859.rc1989048637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859#discussion_r1989661230
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -242,16 +264,20 @@ let
> [...]
> +          # flags will remove unused sections from all shared libraries and binaries - including
> +          # those paths. This avoids a lot of circular dependency problems with different outputs,
> +          # and allows splitting them cleanly.
> +          CFLAGS =
> +            "-fdata-sections -ffunction-sections"
> +            + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections");
> +        }
> +        // lib.optionalAttrs perlSupport { PERL = lib.getExe perl; }

Yes, we do, otherwise it gives some error at build time.
