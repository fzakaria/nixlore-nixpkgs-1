From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: fix undefined reference in version script with llvm bintools
Date: Sat, 25 Jan 2025 16:00:42 +0000
Message-ID: <374721.rc1929567914@nixpkgs.nixlore.dev>
In-Reply-To: <374721.rc1929565938@nixpkgs.nixlore.dev>
References: <374721@nixpkgs.nixlore.dev> <374721.rc1929565938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374721#discussion_r1929567914
X-GitHub-Login: RossComputerGuy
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

Changed it, I think the `configureFlags` way should work and prevent a mass rebuild.
