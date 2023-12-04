From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammar: ensure enough space when updating id of shared lib on Darwin
Date: Mon, 04 Dec 2023 07:30:16 +0000
Message-ID: <271974.c1837982085@nixpkgs.nixlore.dev>
In-Reply-To: <271974@nixpkgs.nixlore.dev>
References: <271974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271974#issuecomment-1837982085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i see -- could this be solved by using overrideAttrs to modify the build locally? doing something like ...
```sh
nix build --impure --expr \
'with import ./. {}; tree-sitter-grammars.tree-sitter-clojure.overrideAttrs(prev: { env = (prev.env or {} ) // { NIX_LDFLAGS = "-headerpad_max_install_names"; };})'
```
or
```sh
nix build --impure --expr \
'with import <nixpkgs> {}; tree-sitter-grammars.tree-sitter-clojure.overrideAttrs(prev: { env = (prev.env or {} ) // { NIX_LDFLAGS = "-headerpad_max_install_names"; };})'
```
that wouldn't require updating nixpkgs?

----

i am not sure if the migration to staging went well -- it seems like perhaps a bunch of people got pulled and might ask to close the PR (can open a new one). I am not entirely sure as i've never delt with this on nixkgs but this link might be helpful:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#something-went-wrong-and-a-lot-of-people-were-pinged
