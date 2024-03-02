From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Sat, 02 Mar 2024 16:06:31 +0000
Message-ID: <276695.rc1509998333@nixpkgs.nixlore.dev>
In-Reply-To: <276695.rc1509649159@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.rc1509649159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1509998333
X-GitHub-Login: katexochen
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

I didn't introduce or changed that line in a previous commit, it was only moved (that's why GitHub is showing it as added), so I thought a separate commit for a fix that is otherwise unrelated to this PR would make sense.
