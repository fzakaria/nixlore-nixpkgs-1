From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Tue, 10 Sep 2024 22:34:04 +0000
Message-ID: <273170.c2342254448@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-2342254448
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that since https://github.com/NixOS/nix/pull/11079 made its way into Nix 2.24, the current behavior of [exporting the `NIX_PATH` environment variable](https://github.com/NixOS/nixpkgs/blob/4d92e0ad9cfb17b852e9391bff389d49e5ed1081/nixos/modules/config/nix-channel.nix#L92-L96) even when `nix.nixPath` is empty seems to no longer be appropriate.

An _empty value_ now effectively prevents `extra-nix-path` from having any effect, so the [option set by the installer](https://github.com/DeterminateSystems/nix/blob/5dad5cea44bafbace2b3a170799c0b2f88982649/flake.nix#L123) is ignored since Nix 2.24, which I have found to be very confusing until I stumbled upon the aforementioned Nix PR.

This can detect and fix the problem in a Zsh RC file:

```nix
programs.zsh.shellInit = ''(( ''${+NIX_PATH} )) && [[ -z ''${NIX_PATH} ]] && unset NIX_PATH'';
```
