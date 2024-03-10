From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sun, 10 Mar 2024 13:52:40 +0000
Message-ID: <286822.rc1518860024@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1518673491@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1518673491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1518860024
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
> @@ -16,13 +16,21 @@ addToLuaSearchPathWithCustomDelimiter() {
> [...]
>  
> -  export "${varName}=${!varName:+${!varName};}${absPattern}"
> +  # export only if the folder contains lua files
> +  shopt -s globstar
> +  for _file in "$topDir"/**.lua; do
> +    export "${varName}=${!varName:+${!varName};}${absPattern}"
> +    return;
> +  done

the advantage of the glob is that we can remove the `LuaPathSearchPaths` repetition you mentioned at the cost of including derivations that may not contain lua files readable from the interpreter LUA_PATH. It's an ok tradeoff I would say
