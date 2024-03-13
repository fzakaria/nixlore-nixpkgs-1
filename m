From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 13 Mar 2024 16:24:47 +0000
Message-ID: <286822.rc1523573054@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1523573054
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

i'm not super familiar with how `shopt` works, but if we return here, won't `shopt` stay set?

also, the indentation on this line doesn't quite match.
