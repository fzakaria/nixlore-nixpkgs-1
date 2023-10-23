From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Mon, 23 Oct 2023 07:38:33 +0000
Message-ID: <262123.c1774599031@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#issuecomment-1774599031
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, note that setuptoolsRustBuildHook.__spliced doesn't exist. Something is really borked here.

It's this https://github.com/NixOS/nixpkgs/pull/228139
The hooks aren't spliced withing the sets `callPackage` but they will be spliced outside of it

`pkgsCross.aarch64-multiplatform.__splicedPackages.python3Packages.setuptoolsRustBuildHook.__spliced` is spliced

```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.python3.pkgs.setuptoolsRustBuildHook.__spliced
error: attribute '__spliced' missing
```
is the fault of https://github.com/NixOS/nixpkgs/issues/211340
