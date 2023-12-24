From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: nixpkgs-review broken by evaluation dependencies
Date: Sun, 24 Dec 2023 20:19:04 +0000
Message-ID: <275939.c1868587692@nixpkgs.nixlore.dev>
In-Reply-To: <275939@nixpkgs.nixlore.dev>
References: <275939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275939#issuecomment-1868587692
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smaller repro:
```
nix-repl> pkgs = import <nixpkgs> { config = { cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; allowBroken = true; allowUnfree = true; }; }
nix-repl> builtins.attrNames pkgs.cudaPackages_10
(same error)
```
The reason this happens is that https://github.com/NixOS/nixpkgs/blob/5c31bdf411156ef06cd876c86ce8126e499f69c0/pkgs/development/cuda-modules/flags.nix#L92-L94 only contains capabilities up to `7.5`
