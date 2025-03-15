From: "nathanregner" <nathanregner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-language-service-cli: init at 3.5.0
Date: Sat, 15 Mar 2025 21:39:33 +0000
Message-ID: <384397.rc1997338853@nixpkgs.nixlore.dev>
In-Reply-To: <384397.rc1997329927@nixpkgs.nixlore.dev>
References: <384397@nixpkgs.nixlore.dev> <384397.rc1997329927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384397#discussion_r1997338853
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphql-language-service-cli/updater.sh b/pkgs/by-name/gr/graphql-language-service-cli/updater.sh
> @@ -0,0 +1,22 @@
> [...]
> +)
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
> +    echo "Already up to date!"
> +    exit 0
> +fi
> +
> +nix-update graphql-language-service-cli --version $version

Sadly, no. At least not without a fix to nix-update. I think this is the same issue as https://github.com/Mic92/nix-update/issues/231; left a comment a few lines up

```
nix_update.errors.VersionError: Not version matched the regex. The following versions were found:
graphql-language-service-server@2.14.1
graphiql@3.8.3
graphiql@3.8.2
@graphiql/react@0.28.2
@graphiql/react@0.28.1
@graphiql/plugin-explorer@3.2.5
graphiql@3.8.1
graphiql@3.8.0
@graphiql/react@0.28.0
@graphiql/react@0.27.1
```
