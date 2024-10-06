From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sun, 06 Oct 2024 22:56:54 +0000
Message-ID: <344541.rc1789287409@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1788502235@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1788502235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1789287409
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -13,46 +13,11 @@
> [...]
> -  makeNeovimConfig =
> -    { withPython3 ? true
> -    /* the function you would have passed to python3.withPackages */
> -    , extraPython3Packages ? (_: [ ])
> -    , withNodeJs ? false
> -    , withRuby ? true
> -    /* the function you would have passed to lua.withPackages */
> -    , extraLuaPackages ? (_: [ ])

you are absolutely correct. I would like to avoid adding them to the wrapper as extraLuaPackages was a workaround to specify plugin dependencies. Lua dependencies are now loaded correctly in the wrapper via shell hooks. A user could call the wrapper directly adding its own wrapper args to add externmal lua dependencies or convert a lua package with `buildNeovimPlugin`
