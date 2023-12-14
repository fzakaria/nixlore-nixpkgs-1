From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Thu, 14 Dec 2023 12:33:49 +0000
Message-ID: <271885.rc1426662093@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425903748@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425903748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1426662093
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,236 @@
> [...]
> +      mkdir -p $out/web/node_modules/@goauthentik/
> +      cp -r ${src}/web $out/
> +      cp -r ${src}/website $out/
> +      cp -r ${clientapi} $out/web/node_modules/@goauthentik/api
> +    '';
> +    npmDepsHash = "sha256-5aCKlArtoEijGqeYiY3zoV0Qo7/Xt5hSXbmy2uYZpok=";
> +
> +    postPatch = "cd web";

Doesn't work, `buildNpmPackage` does not find the package-lock.json otherwise.
