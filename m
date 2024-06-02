From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: build from source
Date: Sun, 02 Jun 2024 19:55:48 +0000
Message-ID: <316329.rc1623643083@nixpkgs.nixlore.dev>
In-Reply-To: <316329.patch.fbe20f603bb6@nixpkgs.nixlore.dev>
References: <316329@nixpkgs.nixlore.dev> <316329.patch.fbe20f603bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316329#discussion_r1623643083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -16,23 +16,44 @@
> [...]
> +    # use webpack directly instead of 'make frontend' as the packages are already installed
> +    buildPhase = ''
> +      BROWSERSLIST_IGNORE_OLD_DATA=true npx webpack
> +    '';
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -R public $out/
> +    '';

```suggestion
    pname = "gitea-frontend";
    inherit (gitea) src version meta;

    npmDepsHash = "sha256-gXBBiDIIS0aW6qK37HcF0AuJOliblinznRVXoo6DV1s=";

    # use webpack directly instead of 'make frontend' as the packages are already installed
    buildPhase = ''
      BROWSERSLIST_IGNORE_OLD_DATA=true npx webpack
    '';

    installPhase = ''
      mkdir -p $out
      cp -R public $out/
    '';
```
