From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 09 Mar 2024 22:21:00 +0000
Message-ID: <286822.rc1518673491@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1518673491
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

using `**` here seems like a bad idea as long `$topDir` could easily be a derivation's root
