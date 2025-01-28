From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Tue, 28 Jan 2025 21:28:47 +0000
Message-ID: <319325.rc1932881149@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1929565867@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1929565867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1932881149
X-GitHub-Login: wolfgangwalther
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

> I thought nix gets it from lua.luaPathSearchPaths and puts it in there with substituteAll?

That's kind of the problem with substituteAll - it won't tell you when there is a problem. The substituteAll did not provide `lua`, thus it was not replaced.

> Maybe someone forgot and now its been bugged this whole time?

Any idea how that could be tested?
