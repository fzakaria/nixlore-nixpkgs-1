From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: fix cross-compilation issues
Date: Wed, 09 Jul 2025 08:50:55 +0000
Message-ID: <423545.rc2194445277@nixpkgs.nixlore.dev>
In-Reply-To: <423545.patch.f085ad6d3a74@nixpkgs.nixlore.dev>
References: <423545@nixpkgs.nixlore.dev> <423545.patch.f085ad6d3a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423545#discussion_r2194445277
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
> @@ -82,18 +84,29 @@ stdenv.mkDerivation rec {
> [...]
> -      --replace install-writable-directory "" \
> -      --replace install-apisoc-directory ""   \
> -      --replace install-api-key ""
> -  '';
> +      # Skip impure operations
> +      substituteInPlace Programs/Makefile.in    \
> +        --replace-fail install-apisoc-directory ""   \
> +        --replace-fail install-api-key ""

What happened to `install-writable-directory` ? If its no longer a thing anymore, fine by me, just wondering.
