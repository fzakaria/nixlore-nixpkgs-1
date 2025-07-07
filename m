From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Mon, 07 Jul 2025 18:46:37 +0000
Message-ID: <422975.rc2190810445@nixpkgs.nixlore.dev>
In-Reply-To: <422975.patch.71e3980f188d@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev> <422975.patch.71e3980f188d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#discussion_r2190810445
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -108,6 +117,23 @@ in
> [...]
> +            # To ensure stable derivations, we need to set permissions
> +            # consistently, namely:
> +            # * All files with `-exec` suffix have 555.
> +            # * All other files have 444.
> +            # * All folders have 555.
> +            # See https://github.com/NixOS/nixpkgs/pull/350063
> +            # See https://github.com/NixOS/nixpkgs/issues/422889
> +            if [[ ${version} -ge 2 ]]; then

```suggestion
            if [[ ${toString version} -ge 2 ]]; then
```
