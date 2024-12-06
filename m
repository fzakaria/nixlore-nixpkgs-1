From: "olafkfreund" <olafkfreund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: fix alias neovim is still in node-packages.nix
Date: Fri, 06 Dec 2024 11:20:42 +0000
Message-ID: <357119.c2522935943@nixpkgs.nixlore.dev>
In-Reply-To: <357119@nixpkgs.nixlore.dev>
References: <357119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357119#issuecomment-2522935943
X-GitHub-Login: olafkfreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting: 

```
error: Alias neovim is still in node-packages.nix
┏━ 1 Errors: 
 ⋮ 
┃              |     ^
┃            14|     then lib.removeAttrs alias ["recurseForDerivations"]
┃ 
┃        … from call site
┃          at /nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source/pkgs/development/node-packages/aliases.nix:34:1…
┃            33|         (removeRecurseForDerivations
┃            34|           (checkInPkgs n alias)))
┃              |            ^
┃            35|       aliases;
┃ 
┃        … while calling 'checkInPkgs'
┃          at /nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source/pkgs/development/node-packages/aliases.nix:25:2…
┃            24|   # Make sure that we are not shadowing something from node-packages.nix.
┃            25|   checkInPkgs = n: alias:
┃              |                    ^
┃            26|     if builtins.hasAttr n super
┃ 
┃        … while calling the 'throw' builtin
┃          at /nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source/pkgs/development/node-packages/aliases.nix:27:1…
┃            26|     if builtins.hasAttr n super
┃            27|     then throw "Alias ${n} is still in node-packages.nix"
┃              |          ^
┃            28|     else alias;
┃ 
┃        error: Alias neovim is still in node-packages.ni
```x
