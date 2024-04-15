From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig_0_11
Date: Mon, 15 Apr 2024 12:46:03 +0000
Message-ID: <299091.c2056770222@nixpkgs.nixlore.dev>
In-Reply-To: <299091@nixpkgs.nixlore.dev>
References: <299091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299091#issuecomment-2056770222
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, zig also doesn't build on aarch64-darwin, breaking many packages that are built with it.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0pre20240320_7d2ead5`
 ```
 
 [Hydra has failed to build zig on darwin for three weeks now](https://hydra.nixos.org/build/255106555)
