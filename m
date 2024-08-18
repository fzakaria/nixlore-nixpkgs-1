From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: create `env-vars` file before writing data to it
Date: Sun, 18 Aug 2024 13:48:56 +0000
Message-ID: <335593.rc1720982171@nixpkgs.nixlore.dev>
In-Reply-To: <335593.patch.d00775c1d9a3@nixpkgs.nixlore.dev>
References: <335593@nixpkgs.nixlore.dev> <335593.patch.d00775c1d9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335593#discussion_r1720982171
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1121,7 +1121,10 @@ substituteAllInPlace() {
>  # the environment used for building.
>  dumpVars() {
>      if [ "${noDumpEnvVars:-0}" != 1 ]; then
> -        install -m 0600 <(export 2>/dev/null) "$NIX_BUILD_TOP/env-vars" || true
> +        # Darwin do not like install(1) being called with /dev/stdin or fd from process substitution
> +        # so we first create the file and then write to it

Just some small grammar changes on the comment
```suggestion
        # Darwin does not like install(1) being called with /dev/stdin or fd from process substitution
        # so first we create the file and then write to it
```
