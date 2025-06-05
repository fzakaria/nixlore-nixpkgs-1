From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Thu, 05 Jun 2025 19:23:11 +0000
Message-ID: <262427.rc2129980239@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.257c0b3921d4@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.257c0b3921d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2129980239
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  npmDepsHash = "sha256-inWQray0Vhl0xEil54C0HC92+D59oLbWYMl+7lpUsjI=";
> +
> +  # Homebridge's clean phase attempts to install rimraf directly, which fails in nix builds
> +  # rimraf is already in the declared dependencies, so we just don't need to do it.
> +  # This will replace "npm install rimraf && rimraf lib/" with "rimraf lib/".
> +  preBuild = ''
> +    cat package.json | ${pkgs.jq}/bin/jq '.scripts.clean = "rimraf lib/"' > package.json.tmp

```suggestion
    cat package.json | ${jq}/bin/jq '.scripts.clean = "rimraf lib/"' > package.json.tmp
```
