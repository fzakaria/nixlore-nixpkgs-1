From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xmonad: fails to compile xmonad.hs config
Date: Fri, 04 Apr 2025 06:56:50 +0000
Message-ID: <395878.c2777714234@nixpkgs.nixlore.dev>
In-Reply-To: <395878@nixpkgs.nixlore.dev>
References: <395878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395878#issuecomment-2777714234
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors are due to xmonad attempting to recompile from `~/.config` which fails as expected and should be harmless.
The `windowManager.xmonad.config` option should be mostly independent of everything else going on on your system, but a `nixos-rebuild switch` will just put the new xmonad binary in your PATH and not execute it yet. You can do that manually with `xmonad --restart`.
You might want to read the `services.xserver.windowManager.xmonad.config` section of `man configuration.nix`.
