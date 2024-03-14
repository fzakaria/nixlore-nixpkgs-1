From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 14 Mar 2024 19:48:11 +0000
Message-ID: <286822.rc1525412377@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1523573054@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1523573054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1525412377
X-GitHub-Login: lolbinarycat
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

> With this PR, the setup-hook is still broken as it doesn't respect the interpreter LUA_PATH

i'm pretty sure adding `;;` to LUA_PATH fixes that?  are you doing your testing on staging?
