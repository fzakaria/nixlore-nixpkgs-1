From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] azure-cli: remove unnecessary pins
Date: Sat, 13 Jul 2024 20:30:22 +0000
Message-ID: <326840.rc1676940816@nixpkgs.nixlore.dev>
In-Reply-To: <326840.patch.db09ceb5bbdc@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev> <326840.patch.db09ceb5bbdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840#discussion_r1676940816
X-GitHub-Login: superherointj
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

Saving it directly to `pkgs/by-name/az/azure-cli/extensions-generated.nix` was problematic, depending on which directory `nix run` is executed it would fail or not. Local file seemed simple enough. (And I got tired of tweaking things.)

My initial plan was an update script, but unfortunately I've run out of time for it. So I have to cut short this.
