From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Fri, 24 Jan 2025 00:40:01 +0000
Message-ID: <366043.rc1927928680@nixpkgs.nixlore.dev>
In-Reply-To: <366043.rc1922906348@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.rc1922906348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1927928680
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    hash = "sha256-x7PljFqxC3Zht3ZEAZTA6/BClZ0g7VH2HpQLGKqQ8qo=";
> +  };
> +  frontend-build = stdenvNoCC.mkDerivation (finalAttrs: {
> +    pname = "fedistar-frontend";
> +    inherit version src;
> +    pnpmDeps = pnpm.fetchDeps {
> +      inherit pname version src;
> +      hash = "sha256-RqTAb01W8/qcQonh44bT7zeeJEuLekfZW66mfT2vYYw=";

(to reproduce, build the frontend, update the hash, go a garbage collection, and do it again. Different hash)
