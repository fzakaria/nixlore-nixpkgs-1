From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Thu, 14 Dec 2023 12:42:48 +0000
Message-ID: <271885.rc1426671145@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425904021@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425904021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1426671145
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,236 @@
> [...]
> +
> +  webui = buildNpmPackage {
> +    pname = "authentik-webui";
> +    inherit version;
> +    src = runCommand "authentik-webui-source" {} ''
> +      mkdir -p $out/web/node_modules/@goauthentik/
> +      cp -r ${src}/web $out/
> +      cp -r ${src}/website $out/

The first one has to be copied because the build tried to write in there, I've symlinked the rest
