From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: properly built sharp dependency against system libvips
Date: Wed, 11 Jun 2025 22:56:35 +0000
Message-ID: <415805.rc2141236442@nixpkgs.nixlore.dev>
In-Reply-To: <415805.patch.ad0130f5774d@nixpkgs.nixlore.dev>
References: <415805@nixpkgs.nixlore.dev> <415805.patch.ad0130f5774d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415805#discussion_r2141236442
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -43,16 +46,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Force build of sharp against native libvips (requires running install scripts)
> +  preBuild = ''
> +    pnpm config set nodedir ${nodejs_24}
> +    pnpm install \
> +          --force \
> +          --offline \
> +          --frozen-lockfile
> +  '';

Since we're already defining our own `buildPhase`, why not put this there?
