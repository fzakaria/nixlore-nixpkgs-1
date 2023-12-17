From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Sun, 17 Dec 2023 22:17:43 +0000
Message-ID: <271885.rc1429289162@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1429289162
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    nativeBuildInputs = [ openapi-generator-cli ];
> +    buildPhase = ''
> +      openapi-generator-cli generate -i ./schema.yml \
> +      -g typescript-fetch -o $out \
> +      -c ./scripts/api-ts-config.yaml \
> +        --additional-properties=npmVersion=${nodejs.pkgs.npm.version} \
> +      --git-repo-id authentik --git-user-id goauthentik
> +    '';

```suggestion
    nativeBuildInputs = [ openapi-generator-cli ];
    
    buildPhase = ''
      runHook preBuild
      
      openapi-generator-cli generate \
        -i ./schema.yml \
        -g typescript-fetch \
        -o $out \
        -c ./scripts/api-ts-config.yaml \
        --additional-properties=npmVersion=${nodejs.pkgs.npm.version} \
        --git-repo-id authentik \
        --git-user-id goauthentik
        
      runHook postBuild
    '';
```
