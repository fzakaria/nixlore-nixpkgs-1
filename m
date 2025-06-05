From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Thu, 05 Jun 2025 19:38:41 +0000
Message-ID: <262427.rc2130045948@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2130045948
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      };
> +    in
> +    ''
> +      # Tricky way to run npmConfigHook multiple times
> +      (
> +        source ${npmHooks.npmConfigHook}/nix-support/setup-hook
> +        npmRoot=ui npmDeps=${npmDeps_ui} makeCacheWritable= npmConfigHook
> +      )

```suggestion
  npmDepsHash = "sha256-aqG9GQ2gdrCz+lxTOVYFo96jusb710KkguN/5R0Ye6c=";

  # Deps src and hash for ui subdirectory
  npmDeps_ui = fetchNpmDeps {
    name = "npm-deps-ui";
    src = "${finalAttrs.src}/ui";
    hash = "sha256-WHGg2sINF1fH3tnuZsf+yjqoyWSPU5osOhuZb5VU+8I=";
  };

  # Need to also run npm ci in the ui subdirectory
  preBuild =  
    ''
      # Tricky way to run npmConfigHook multiple times
      (
        source ${npmHooks.npmConfigHook}/nix-support/setup-hook
        npmRoot=ui npmDeps=${finalAttrs.npmDeps_ui} makeCacheWritable= npmConfigHook
      )
```

something like this.
