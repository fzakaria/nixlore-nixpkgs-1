From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Sat, 25 Jan 2025 15:46:25 +0000
Message-ID: <319325.rc1929565867@nixpkgs.nixlore.dev>
In-Reply-To: <319325.patch.665f3f694bfc@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.patch.665f3f694bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1929565867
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

I came here while working on #237216. When replacing substituteAll with replaceVars, i get an error because `@lua@` is not substituted - it's not passed in as a replacement. I'm trying to figure out whether we need to do that or just remove the code that uses it.

This seems to have been copied over from `lua-5/wrap.sh`, but some lines are commented out.

So:
- The `# set -x` can probably just be removed, likely a left-over from debugging.
- The `# declare -gA luaPathsSeen=()` can be removed, it has been moved to the top of the file.
- The `luaPathsSeen["@lua@"]=1` line is not working as expected right now, because it uses the literal string `"@lua@"` and not a replacement. As such, I could probably just remove it.. but maybe this is a bug waiting to be fixed instead?
- Why is `# addToSearchPath program_PATH @lua@/bin` commented out? May just because... it didn't work because of the missing replacement?

TLDR: Should I rather pass in `lua` for replacement or remove those useless lines to fix it?
