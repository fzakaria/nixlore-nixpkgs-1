From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Mon, 27 Jan 2025 01:14:51 +0000
Message-ID: <319325.rc1929914451@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1929565867@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1929565867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1929914451
X-GitHub-Login: BirdeeHub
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

```
   program_PATH=
   luaPathsSeen["@lua@"]=1
```
  
  ^ is this not being replaced when the script is made available and ran?

I didnt write the code mentioned but I THOUGHT I knew what that did?
  
  I thought nix gets it from lua.luaPathSearchPaths and puts it in there with substituteAll?
  
  Does it not? Maybe someone forgot and now its been bugged this whole time?
