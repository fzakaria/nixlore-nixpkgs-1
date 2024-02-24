From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Sat, 24 Feb 2024 15:26:05 +0000
Message-ID: <276695.rc1501586237@nixpkgs.nixlore.dev>
In-Reply-To: <276695.rc1486453543@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.rc1486453543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1501586237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -187,7 +246,12 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage {
> [...]
>      wrapProgram $out/bin/az \
> -      --set PYTHONPATH $PYTHONPATH
> +  '' + lib.optionalString withImmutableConfig ''
> +    --set AZURE_IMMUTABLE_DIR $out/etc/azure \
> +  '' + lib.optionalString (withExtensions != [ ]) ''
> +    --set AZURE_EXTENSION_DIR ${extensionDir} \
> +  '' + ''
> +    --set PYTHONPATH $PYTHONPATH

Depending on what we need, we can either just prefix python.sitePackages https://github.com/NixOS/nixpkgs/blob/beea7e8ff8b7a3de32b9fe9d7473d99b5c1da503/pkgs/applications/audio/osdlyrics/default.nix#L75 , use withPackages https://github.com/NixOS/nixpkgs/blob/beea7e8ff8b7a3de32b9fe9d7473d99b5c1da503/nixos/modules/services/continuous-integration/buildbot/master.nix#L273 or make pythonPath https://github.com/NixOS/nixpkgs/blob/beea7e8ff8b7a3de32b9fe9d7473d99b5c1da503/nixos/modules/services/misc/tandoor-recipes.nix#L133 

I didn't look into what is more correct and the best solution here though
