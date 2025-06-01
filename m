From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Sun, 01 Jun 2025 09:33:57 +0000
Message-ID: <411803.rc2118941432@nixpkgs.nixlore.dev>
In-Reply-To: <411803.rc2118915890@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev> <411803.rc2118915890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#discussion_r2118941432
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -67,6 +71,10 @@ buildNpmPackage rec {
>      # disable telemetry
>      substituteInPlace packages/bruno-app/src/providers/App/index.js \
>        --replace-fail "useTelemetry({ version });" ""
> +
> +    # fix version reported in sidebar and about page
> +    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-electron/package.json | sponge packages/bruno-electron/package.json
> +    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-app/package.json | sponge packages/bruno-app/package.json

Oh nice, thanks
