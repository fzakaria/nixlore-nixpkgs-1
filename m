From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Tue, 28 Jan 2025 21:49:12 +0000
Message-ID: <319325.rc1932906740@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1929565867@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1929565867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1932906740
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/utils.sh b/pkgs/development/interpreters/lua-5/utils.sh
> @@ -49,6 +93,43 @@ addToLuaPath() {
> [...]
> +#   # shellcheck disable=SC2034
> +  program_PATH=
> +  luaPathsSeen["@lua@"]=1
> +#   addToSearchPath program_PATH @lua@/bin
> +  for path in $luaPath; do
> +    _addToLuaPath "$path"
> +  done
> +}

IMO if it went unnoticed dont worry about it and change what you need. 
There are some tests in `nix-build -A lua.tests neovim.tests` but probably some of them are already broken on master so dont waste time on this.
