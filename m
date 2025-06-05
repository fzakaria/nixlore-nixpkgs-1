From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Thu, 05 Jun 2025 19:21:03 +0000
Message-ID: <262427.rc2129970413@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2129970413
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  preBuild =
> +    let
> +      # Deps src and hash for ui subdirectory
> +      npmDeps_ui = fetchNpmDeps {
> +        name = "npm-deps-ui";
> +        src = "${finalAttrs.src}/ui";
> +        hash = "sha256-WHGg2sINF1fH3tnuZsf+yjqoyWSPU5osOhuZb5VU+8I=";
> +      };

this will be a nightmare to override.

I think we can bring this out (still inside finalAttrs) and access it using `finalAttrs.npmDeps_ui`.
