From: "DxCx" <DxCx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot is broken on wlroots-based compositors because USE_WAYLAND_GRIM is not set.
Date: Tue, 04 Mar 2025 11:11:56 +0000
Message-ID: <292700.c2697146244@nixpkgs.nixlore.dev>
In-Reply-To: <292700@nixpkgs.nixlore.dev>
References: <292700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292700#issuecomment-2697146244
X-GitHub-Login: DxCx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for future readers like myself, now that its in nix pkgs master, 
based on
https://wiki.nixos.org/wiki/Flameshot
the suggested way to use it is
```
services.flameshot = {
  enable = true;
  package = pkgs.flameshot.override { enableWlrSupport = true; };
};
```
