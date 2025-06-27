From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Fri, 27 Jun 2025 13:04:32 +0000
Message-ID: <409821.rc2172007448@nixpkgs.nixlore.dev>
In-Reply-To: <409821.rc2171980155@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev> <409821.rc2171980155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#discussion_r2172007448
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +rustPlatform.buildRustPackage (
> +  finalAttrs:
> +  let
> +    warpgate-web =
> +      let
> +        # use an old version because newer version will generate files that fail to be compiled
> +        openapi-generator-cli-7p7 = openapi-generator-cli.overrideAttrs (old: {
> +          version = "7.7.0";

I tried with 7.9.0 back when we are at 24.11 and it was also broken, so I just went with what was specified by the developer.
