From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Mon, 11 Mar 2024 15:10:52 +0000
Message-ID: <286822.rc1519887947@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1518673491@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1518673491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1519887947
X-GitHub-Login: lolbinarycat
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

apon further review of the code, i realized this isn't actually the problem, but instead the problem was with unprefixed paths being added to LUA_PATH_PATTERN, but since that has been taken out, this issue is now resolved.
