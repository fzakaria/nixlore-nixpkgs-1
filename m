From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] azure-cli: remove unnecessary pins
Date: Sun, 14 Jul 2024 16:10:55 +0000
Message-ID: <326840.rc1677163347@nixpkgs.nixlore.dev>
In-Reply-To: <326840.rc1676940816@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev> <326840.rc1676940816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840#discussion_r1677163347
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -413,9 +376,22 @@ py.pkgs.toPythonApplication (
> [...]
> +        echo "{ mkAzExtension }:" >> $FILE
> +        echo "{" >> $FILE
> +        ${./query-extension-index.sh} --requirements=false --download --nix --cli-version=${version} \
> +          | xargs -n1 -d '\n' echo " " >> $FILE
> +        echo "" >> $FILE
> +        echo "}" >> $FILE
> +        echo "Extension was saved to \"extensions-generated.nix\" file."
> +        echo "Move it to \"{nixpkgs}/pkgs/by-name/az/azure-cli/extensions-generated.nix\"."

I can take a look on improving this further after the PR is merged.
