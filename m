From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Mon, 12 Feb 2024 16:31:20 +0000
Message-ID: <276695.rc1486453543@nixpkgs.nixlore.dev>
In-Reply-To: <276695.patch.aacf05daec31@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.patch.aacf05daec31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1486453543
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

This leaks inputs from all phases, if there any. Better to use the better functions.
