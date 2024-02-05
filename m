From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:41:51 +0000
Message-ID: <286522.rc1478727421@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478611138@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478611138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478727421
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/akonadi-search/default.nix b/pkgs/kde/gear/akonadi-search/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoRoot = "agent/rs/htmlparser";
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    # include version in the name so we invalidate the FOD
> +    name = "${pname}-${version}";
> +    src = sources.${pname};
> +    sourceRoot = "${pname}-${version}/${cargoRoot}";
> +    sha256 = cargoSha256;

Fixed.
