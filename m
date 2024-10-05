From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sat, 05 Oct 2024 03:44:44 +0000
Message-ID: <344541.rc1788502235@nixpkgs.nixlore.dev>
In-Reply-To: <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1788502235
X-GitHub-Login: khaneliman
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

What's the new expected way of handling adding extraLuaPackages to a config? I didn't see this argument moved to the wrapper like extraPython3Packages was.
