From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 23 May 2024 02:39:51 +0000
Message-ID: <311836.rc1610891022@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1606050988@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1606050988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1610891022
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
> @@ -0,0 +1,91 @@
> [...]
> +        maintainers = with maintainers; [ ericson2314 ];
> +        platforms = platforms.openbsd;
> +        license = licenses.bsd2;
> +      };
> +    }
> +    // lib.optionalAttrs stdenv'.hasCC {
> +      # TODO should CC wrapper set this?
> +      CPP = "${stdenv'.cc.targetPrefix}cpp";

Actually yes, because if we don't have a CC then we don't have a `stdenv'.cc.targetPrefix`. And trying to be clever about this can introduce infinite recursion.
