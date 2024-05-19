From: "Jacob-P-Busby" <Jacob-P-Busby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules 7.0.12-6.9
Date: Sun, 19 May 2024 12:20:19 +0000
Message-ID: <312336.c2119216671@nixpkgs.nixlore.dev>
In-Reply-To: <312336@nixpkgs.nixlore.dev>
References: <312336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312336#issuecomment-2119216671
X-GitHub-Login: Jacob-P-Busby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem with kernel 6.8.9, creating the same build log as mentioned above.

Zero clue about the build process for the virtualbox package, but I've temporarily commented out `virtualisation.virtualbox.host.enable = true;` and it solved the issue.

I'm not too knowledgeable on how nix packages are built, but as the log mentions c code, there may have been a regression upstream with the actual source code. This is just a guess though.

nix-info:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240505.25865a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/3pif36ks3f56py4wb1dkq6sh0nkf3ygj-source`
```
