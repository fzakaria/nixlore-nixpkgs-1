From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gamescope
Date: Mon, 26 Feb 2024 06:43:59 +0000
Message-ID: <291505.c1963422057@nixpkgs.nixlore.dev>
In-Reply-To: <291505@nixpkgs.nixlore.dev>
References: <291505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291505#issuecomment-1963422057
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

find out what happened. I'm using https://github.com/nix-community/nixpkgs-wayland , sorry for bothering. 

solved by 

```
programs.gamescope = {
    enable = true;
    package = pkgs.gamescope.override { wlroots = pkgs.wlroots_0_17; };
  };
```

Is it good to replace https://github.com/NixOS/nixpkgs/blob/71b65d1bc48ff7ace2f31ab162370255bb393c6e/pkgs/applications/window-managers/gamescope/default.nix#L25 with `wlroots_0_17` ?
