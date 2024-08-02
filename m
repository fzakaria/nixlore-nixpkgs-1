From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Fri, 02 Aug 2024 13:10:35 +0000
Message-ID: <331524.rc1701829106@nixpkgs.nixlore.dev>
In-Reply-To: <331524.rc1701143801@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.rc1701143801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1701829106
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "firefly-iii-data-importer";
> +  inherit version;
> +
> +  src = builtins.fetchurl {
> +    url = "https://github.com/firefly-iii/data-importer/releases/download/v${version}/DataImporter-v${version}.zip";
> +    sha256 = "sha256:1ssxhgd6x4lp8ak5zkgj02hvpvdsgxafli9syb9lwrkkr9z8lyyg";
> +  };

I'm having trouble building it from source, apparently the target class `view` isn't found, and I don't know if I missed any step in the build process as there are absolutely no documentation in the source code (or doc website).
I may dig deeper on it later, for now I cannot really do better
