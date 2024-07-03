From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Wed, 03 Jul 2024 13:52:40 +0000
Message-ID: <288691.rc1664233535@nixpkgs.nixlore.dev>
In-Reply-To: <288691.rc1664227210@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev> <288691.rc1664227210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#discussion_r1664233535
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
> @@ -0,0 +1,120 @@
> [...]
> +      SKIP='
> +      multi-dimensional-arrays.sps
> +      time.sps
> +      tables-test.ikarus.sps
> +      lazy.sps
> +      '
> +    '';
> +    # doCheck = false; # for development bc rebuilds take forever

Oh, there are other issues on aarch64-darwin, I guess `akkuPackages.chez-srfi` or `akkuPackages.akku` should be marked as broken there temporarily. x86_64-darwin is fine.
