From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 09 Mar 2024 22:18:19 +0000
Message-ID: <286822.rc1518673224@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.0c9417100fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1518673224
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh b/pkgs/development/interpreters/lua-5/hooks/setup-hook.sh
> @@ -16,13 +16,21 @@ addToLuaSearchPathWithCustomDelimiter() {
>    # delete longest match starting from the lua placeholder '?'
>    local topDir="${absPattern%%\?*}"
>  
> -  # export only if the folder exists else LUA_PATH/LUA_CPATH grow too large
> -  if [[ ! -d "$topDir" ]]; then return; fi

why are you doing this? do you *want* the path to be full of nonexistent files?
