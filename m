From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 13 Mar 2024 21:34:20 +0000
Message-ID: <286822.rc1523943855@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1523573054@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1523573054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1523943855
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
> @@ -27,7 +22,14 @@ addToLuaSearchPathWithCustomDelimiter() {
> [...]
>    if [[ ! -v "${varName}" ]]; then export "${varName}=;;"; fi
>  
> +  # export only if the folder contains lua files
> +  shopt -s globstar
> +
> +  for _file in ${absPattern/\?/\*\*}; do
>    export "${varName}=${!varName:+${!varName};}${absPattern}"
> +    return;

indeed ty. so other hooks dont seem to care about disabling it but I remember reading something about not enabling it by default so I tried to disable it. I 've disabled it before the return and fixed the indentation.

With this PR, the setup-hook is still broken as it doesn't respect the interpreter LUA_PATH but what we could do to finally fix it is to remove the nix LuaPathSearchPaths and generate it from the relative paths in the default LUA_PATH. i.e., in the hook replace:
`  for pattern in @luapathsearchpaths@; do`
with
```
IFS=';'
patterns=()
read -a patterns <<< $(lua -e print(package.path))
# filter out absolute paths from patterns ?
for pattern in patterns; do
```we could even save the resulting patterns into the lua derivation as nix artefact to speed up thing.
