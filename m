From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_{8,9,10}: add updateScript; pnpm_10: 10.6.3 -> 10.6.5
Date: Mon, 17 Mar 2025 15:19:52 +0000
Message-ID: <390687.rc1998998488@nixpkgs.nixlore.dev>
In-Reply-To: <390687.patch.69151f761be3@nixpkgs.nixlore.dev>
References: <390687@nixpkgs.nixlore.dev> <390687.patch.69151f761be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390687#discussion_r1998998488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -75,6 +79,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +
> +        curl_github() {
> +            curl -L ''${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
> +        }
> +
> +        majorVersion=""
> +
> +        latestTag=$(curl_github https://api.github.com/repos/pnpm/pnpm/releases?per_page=100 | jq -r --arg major "${majorVersion}" '[.[].tag_name | select(startswith("v" + $major))][0]')

```suggestion
        latestTag=$(curl -L ''${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/pnpm/pnpm/releases?per_page=100 | jq -r --arg major "${majorVersion}" '[.[].tag_name | select(startswith("v" + $major))][0]')
```
