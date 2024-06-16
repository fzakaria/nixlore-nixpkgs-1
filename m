From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 15:37:03 +0000
Message-ID: <320261.c2171746240@nixpkgs.nixlore.dev>
In-Reply-To: <320261@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#issuecomment-2171746240
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using a named attribute set argument should allow you to pass down the top level args to all the llvm submodules, i think.

This is already happening and I arranged it in https://github.com/NixOS/nixpkgs/pull/307211 exactly to allow this.

Unfortunately, if the argument is not named in the parameter set, you cannot `.override` it, you get an error:
```
error: function 'anonymous lambda' called with unexpected argument 'foo'
```
See for example `nix eval -I nixpkgs=flake:nixpkgs --impure --expr '(import <nixpkgs> {}).llvmPackages.override { foo = 1; }'`.

Therefore, I currently conclude it's necessary to specify the parameters which we want to be able to override as inputs to llvmPackages as this PR does.
