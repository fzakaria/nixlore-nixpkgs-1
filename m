From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Sun, 06 Jul 2025 19:47:05 +0000
Message-ID: <421313.rc2188539678@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2188539678
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -3,39 +3,37 @@
> [...]
> -  # TODO: statically check if mercurial as the https support if the url starts with https.
> -  stdenvNoCC.mkDerivation {
> -    name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
> -    builder = ./builder.sh;
> -    nativeBuildInputs = [ mercurial ];
> +lib.extendMkDerivation {
> +  constructDrv = stdenvNoCC.mkDerivation;
> +  excludeDrvArgNames = [ "name" ];

This can be omitted as `name` is updated in `extendDrvArgs`.
