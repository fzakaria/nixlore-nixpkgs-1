From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbsd.{pathDefinesHook,init,mount}: init
Date: Sun, 28 Dec 2025 00:50:15 +0000
Message-ID: <359419.rc2649404054@nixpkgs.nixlore.dev>
In-Reply-To: <359419.patch.adcce80ec764@nixpkgs.nixlore.dev>
References: <359419@nixpkgs.nixlore.dev> <359419.patch.adcce80ec764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359419#discussion_r2649404054
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/pathDefinesHook/setup-hook.sh
> @@ -0,0 +1,30 @@
> [...]
> +    (
> +        echo "#ifndef _PATH_DEFINES_NIXPKGS_H"
> +        echo "#define _PATH_DEFINES_NIXPKGS_H"
> +        echo "#include_next <paths.h>"
> +        echo
> +        # enumerate environment searching for PATH_DEFINE_*
> +        # https://stackoverflow.com/questions/39529648/how-to-iterate-through-all-the-env-variables-printing-key-and-value
> +        while IFS='=' read -r -d '' envName envValue; do

I don't think iterating through every environment variable is a good idea. Instead you should copy what most of the `*Flags` attrs do; have `pathDefines` as a list of `name=value` you can pass to `mkDerivation`, and then in your hook:

```bash
local allPathDefines=()

concatTo allPathDefines pathDefines pathDefinesArray

shopt -s extglob
local define
for define in "${allPathDefines[@]}"; do
  if [[ $define != *=* ]]; then
    printf 'Error: every pathDefine must be of the form name=value; got %s\n' "$define" >&2
    exit 1
  fi
  local defineName="${define%%=*}"
  local defineValue="${define#*=}"

  if [[ $defineName != [[:alpha:]_]*([[:word]]) ]]; then
    printf 'Error: in pathDefines, %s is not a valid identifier\n' "$defineName" >&2
    exit 1
  fi
  # and don't forget to escape any special chars in defineValue:
  defineValue="${defineValue//'\'/'\\'}"
  defineValue="${defineValue//'"'/'\"'}"
  defineValue="${defineValue//$'\n'/'\n'}"
  defineValue="${defineValue//$'\r'/'\r'}"
  defineValue="${defineValue//$'\t'/'\t'}"
  # ....
  printf '#define %s "%s"\n' "$defineName" "$defineValue"
done
```

This allows space-separated defines to be provided thru an attr you can pass to `mkDerivation`, and defines with spaces can be passed with a hook that runs:

```bash
pathDefinesArray+=("SOME_DEFINE=value with spaces")
```
