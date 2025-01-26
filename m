From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Sun, 26 Jan 2025 22:43:36 +0000
Message-ID: <319325.rc1929887062@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1929565867@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1929565867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1929887062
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

feeel free to remove the commented code. It's a merge where I forgot to remove dead code.
