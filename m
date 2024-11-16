From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 16:25:18 +0000
Message-ID: <355680.c2480642293@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2480642293
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatted this function isn't much better

```nix
  findDependenciesRecursively =
    plugins:
    if plugins == [ ] then
      [ ]
    else
      let
        # reverse so lib.unique prefers the last duplicate plugin instead of the first one
        getPluginDependencies = plugin: lib.reverseList (plugin.dependencies or [ ]);
      in
      lib.unique (
        (findDependenciesRecursively (lib.concatLists (map getPluginDependencies plugins))) ++ plugins
      );
```
