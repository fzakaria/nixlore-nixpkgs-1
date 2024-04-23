From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make parent dir available in fileset.fileFilter
Date: Tue, 23 Apr 2024 23:43:37 +0000
Message-ID: <306371.c2073664752@nixpkgs.nixlore.dev>
In-Reply-To: <306371@nixpkgs.nixlore.dev>
References: <306371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306371#issuecomment-2073664752
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance is a bit more tricky because the fileset combinators are lazy. So e.g. while `fileFilter` by itself always has to recurse throughout the entire directory, if you combine it with e.g. `intersection`, it won't have to. Here's a fun example that creates a file set which contains literally _every_ Nix file on your system, but then limits it to just a single directory:
```
nix-repl> :l <nixpkgs/lib>
Added 428 variables.

nix-repl> :a fileset
Added 13 variables.

nix-repl> nixFiles = fileFilter (file: file.hasExt "nix") /.

nix-repl> trace (intersection nixFiles ~/src/nixpkgs/main/lib/fileset)
trace: /home/tweagysil/src/nixpkgs/main/lib/fileset
trace: - default.nix (regular)
trace: - internal.nix (regular)
trace: - mock-splitRoot.nix (regular)
«lambda @ /nix/store/fmb2gkj0jyd4nzi7xzkp5k1c9pz45v5s-source/lib/fileset/default.nix:225:8»
```
The same will happen with the proposed `withoutDirectories` function.
