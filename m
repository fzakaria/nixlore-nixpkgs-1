From: "21CSM" <21CSM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra package isn't running on macOS?
Date: Tue, 16 Jul 2024 02:13:10 +0000
Message-ID: <327500.c2229869601@nixpkgs.nixlore.dev>
In-Reply-To: <327500@nixpkgs.nixlore.dev>
References: <327500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327500#issuecomment-2229869601
X-GitHub-Login: 21CSM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding nixpkgs to your channels and rerunning ```nix-info```?
```sh
nix-channel --add https://nixos.org/channels/nixos-24.05 nixpkgs
nix-channel --update
nix-shell -p nix-info --run "nix-info -m" 
```
I can't recreate on macOS. It should print something like:
```sh
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `""`
 - nixpkgs: `/Users/21CSM/.nix-defexpr/channels/nixpkgs`
```
