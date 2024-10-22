From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] luaPackages, vimPlugins: update on 2024-10-24
Date: Tue, 22 Oct 2024 22:14:41 +0000
Message-ID: <350532.c2430416888@nixpkgs.nixlore.dev>
In-Reply-To: <350532@nixpkgs.nixlore.dev>
References: <350532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350532#issuecomment-2430416888
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as for your first error
```
┃        > Using dependencies pinned in lockfile: luarocks.lock
┃        > tl 0.24.0-1 is pinned to argparse 0.7.1-1 (not installed)
> Error: Could not satisfy dependency argparse 0.7.1-1: No results matching query were found for Lua 5.4.
```
we dont support lockfiles in nixpkgs/luarocks-nix sadly. lockfiles are in lua but they could probably be grepped. It's probably a bit of work making sure the checksums match etc.
Teal is maybe one of the 2 projects out there (luarocks website) using the lockfiles. I would much prefer for upstream to change the lockfile format to json so that tooling (and for us nixpkgs) can consume it without a lua interpreter.
I have only bad advice here: remove the lockfile ? pin the package ?
