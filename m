From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-language-service-cli: init at 3.5.0
Date: Sat, 15 Mar 2025 21:13:55 +0000
Message-ID: <384397.rc1997329878@nixpkgs.nixlore.dev>
In-Reply-To: <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
References: <384397@nixpkgs.nixlore.dev> <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384397#discussion_r1997329878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphql-language-service-cli/updater.sh b/pkgs/by-name/gr/graphql-language-service-cli/updater.sh
> @@ -0,0 +1,22 @@
> [...]
> +
> +# this package is part of a monorepo with many tags; nix-update only seems to
> +# fetch the 10 most recent
> +# https://github.com/Mic92/nix-update/issues/231
> +owner="graphql"
> +repo="graphiql"
> +version=$(
> +    curl -s "https://api.github.com/repos/graphql/graphiql/git/refs/tags/graphql-language-service-cli" |

```suggestion
    curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/graphql/graphiql/git/refs/tags/graphql-language-service-cli" |
```
