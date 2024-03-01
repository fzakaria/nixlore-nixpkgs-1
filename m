From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Fri, 01 Mar 2024 22:51:08 +0000
Message-ID: <276695.rc1509649159@nixpkgs.nixlore.dev>
In-Reply-To: <276695.patch.aacf05daec31@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.patch.aacf05daec31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1509649159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -254,7 +254,7 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage {
>    '' + lib.optionalString (withExtensions != [ ]) ''
>      --set AZURE_EXTENSION_DIR ${extensionDir} \
>    '' + ''
> -    --set PYTHONPATH $PYTHONPATH
> +    --set PYTHONPATH "${python3.pkgs.makePythonPath propagatedBuildInputs}:$out/${python3.sitePackages}"

We should probably make this a fixup of the original commit
