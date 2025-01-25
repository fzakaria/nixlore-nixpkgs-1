From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: fix undefined reference in version script with llvm bintools
Date: Sat, 25 Jan 2025 15:49:45 +0000
Message-ID: <374721.rc1929566402@nixpkgs.nixlore.dev>
In-Reply-To: <374721.rc1929565938@nixpkgs.nixlore.dev>
References: <374721@nixpkgs.nixlore.dev> <374721.rc1929565938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374721#discussion_r1929566402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
> @@ -6,58 +6,66 @@
> [...]
> +      '';
> +    };
> +  }
> +  //
> +    lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
> +      {
> +        NIX_LDFLAGS = "--undefined-version";
> +      }

It makes the code unnecessarily hard to read and likely causes the big reformat.
