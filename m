From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Fri, 12 Jul 2024 16:50:41 +0000
Message-ID: <301634.rc1676196378@nixpkgs.nixlore.dev>
In-Reply-To: <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1676196378
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,6 +334,35 @@ appendToVar() {
> [...]
> +#        addFlagTo NIX_CFLAGS_COMPILE "--foo=\"bar baz\""
> +addFlagTo() {
> +    local varname="$1"
> +    # Use a different name as in appendToVar to avoid a name clash
> +    local -n _nameref="$1"
> +
> +        # check if variable already exist and if it does then do extra checks
> +    if declare -p "$1" 2> /dev/null | grep -q '^'; then

```suggestion
    if [ ${1+a} ]; then
```
