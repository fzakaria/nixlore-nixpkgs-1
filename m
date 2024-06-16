From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 15:26:11 +0000
Message-ID: <320261.c2171742472@nixpkgs.nixlore.dev>
In-Reply-To: <320261@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#issuecomment-2171742472
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > can this be accomplished with a named attribute set argument?
> 
> Are you suggesting adding an `overrides` arg, and then doing `llvmPackages.override { overrides.ncurses = ...; }`?

no.

https://nix.dev/tutorials/nix-language.html#functions
https://nix.dev/tutorials/nix-language.html#named-attribute-set-argument

using a named attribute set argument should allow you to pass down the top level args to all the llvm submodules, i think.

in the top level llvm you'd use ellipses followed by `@args`. where `args` is the attribute set of all arguments including those not named which are contained in the  `...`.

then when calling the subpackage the attribute set to callPackage is setup using `(args // { patches = [ the patches ]; etc = something; })`.

and the subpackage may need to be modified to take additional arguments so in libcxx say, you have to add an ellipses to the end of the argument set.
