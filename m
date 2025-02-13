From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Thu, 13 Feb 2025 22:26:12 +0000
Message-ID: <369215.c2657839401@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-2657839401
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't blindly forward all builtins, especially because builtins change depending on the Nix version, Nixpkgs needs to be independent of Nix. But also because I'm not sure if all builtins would fit into `lib`, here's a quick brainstorm of which I don't think would fit:
- `langVersion`, `nixVersion`, `nixPath`, `currentSystem`, `import`, `scopedImport`, `storeDir` (impure)
- `abort`/`throw`, `null`/`true`/`false`, `builtins` (effectively language features, accessible without `builtins.`)
- `toPath` (deprecated)
- `derivation`/`derivationStrict`, `fetchGit`/`fetchTarball`/... (complex behavior, probably doesn't fit into `lib`, confusable with `pkgs.fetch*`)
- `findFile` (bad name)
- (maybe others)
