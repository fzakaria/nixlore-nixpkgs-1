From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 22:48:10 +0000
Message-ID: <415055.rc2136618611@nixpkgs.nixlore.dev>
In-Reply-To: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136618611
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kutt/package.nix b/pkgs/by-name/ku/kutt/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  npmDepsHash = "sha256-6TCPP8CNcDfVYFt0/dkL/TZ/H2ATJJDCbx8LiGCEvsc=";
> +
> +  dontNpmBuild = true;
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  postInstall = ''
> +    makeWrapper ${pkgs.nodejs_22}/bin/node $out/bin/kutt --chdir $out/lib/node_modules/kutt --add-flag server/server.js
> +    makeWrapper $out/lib/node_modules/kutt/node_modules/.bin/knex $out/bin/kutt-knex --chdir $out/lib/node_modules/kutt

Usually `makeWrapper` scripts are written multilined for easier maintenance and better readability. Also, if there's no strict requirement to use Node 22 we should use whatever is default in Nixpkgs

```suggestion
    makeWrapper ${lib.getExe pkgs.nodejs} $out/bin/kutt \
      --chdir $out/lib/node_modules/kutt \
      --add-flag server/server.js
      
    makeWrapper $out/lib/node_modules/kutt/node_modules/.bin/knex $out/bin/kutt-knex \
      --chdir $out/lib/node_modules/kutt
```
