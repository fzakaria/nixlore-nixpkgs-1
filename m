From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 01 Jun 2025 19:20:43 +0000
Message-ID: <262427.rc2119474321@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2114584773@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2114584773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2119474321
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # Homebridge's clean phase attempts to install rimraf directly, which fails in nix builds
> +  # rimraf is already in the declared dependencies, so we just don't need to do it.
> +  # This will replace "npm install rimraf && rimraf lib/" with "rimraf lib/".
> +  buildPhase = ''
> +    cat package.json | ${pkgs.jq}/bin/jq '.scripts.clean = "rimraf lib/"' > package.json.tmp
> +    mv package.json.tmp package.json
> +    npm run build
> +  '';

Thanks for this info!  As I was changing it to add the run hooks, I realized I probably only needed to do a preBuild to modify the package.json, rather than override the full buildPhase, so I made that change.
