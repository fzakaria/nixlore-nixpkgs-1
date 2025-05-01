From: "mmirus" <mmirus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: attribute 'maintainers' missing
Date: Thu, 01 May 2025 19:19:06 +0000
Message-ID: <402998.c2845556633@nixpkgs.nixlore.dev>
In-Reply-To: <402998@nixpkgs.nixlore.dev>
References: <402998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402998#issuecomment-2845556633
X-GitHub-Login: mmirus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took me a while to figure this out as a NixOS newbie, but I was able to override `neovim-unwrapped` to add the missing `maintainers` field in my home manager config to be able to keep updating my system until this gets fixed:

```nix
{
  pkgs,
  pkgs-unstable,
  lib,
  config,
  ...
}:

# TODO: delete when https://github.com/NixOS/nixpkgs/issues/402998 is closed
let
  neovim-unwrapped = pkgs-unstable.neovim-unwrapped.overrideAttrs (old: {
    meta = old.meta or { } // {
      maintainers = [ ];
    };
  });
in
{
  # ...

  programs.neovim = {
    enable = true;
    # TODO: revert to `package = pkgs-unstable.neovim-unwrapped;` when https://github.com/NixOS/nixpkgs/issues/402998 is closed
    package = neovim-unwrapped;
    # ...
  };

  # ...
```
