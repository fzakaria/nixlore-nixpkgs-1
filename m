From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Sun, 04 May 2025 14:53:12 +0000
Message-ID: <387337.c2849261757@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-2849261757
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example: the layout of `air-formatter.cargoDeps`:
```
$ ls -A result/
.cargo  source-0  source-1  source-2  source-3  Cargo.lock
```

```
$ cat result/.cargo/config.toml

[source.nixpkgs-vendored-source-0]
directory = "@vendor@/source-0"

[source.crates-io]
replace-with = "nixpkgs-vendored-source-0"

[source.nixpkgs-vendored-source-1]
directory = "@vendor@/source-1"

[source.nixpkgs-original-source-1]
replace-with = "nixpkgs-vendored-source-1"
git = "https://github.com/biomejs/biome"
rev = "2648fa4201be4afd26f44eca1a4e77aac0a67272"

[source.nixpkgs-vendored-source-2]
directory = "@vendor@/source-2"

[source.nixpkgs-original-source-2]
replace-with = "nixpkgs-vendored-source-2"
git = "https://github.com/lionel-/tower-lsp"
branch = "bugfix/patches"

[source.nixpkgs-vendored-source-3]
directory = "@vendor@/source-3"

[source.nixpkgs-original-source-3]
replace-with = "nixpkgs-vendored-source-3"
git = "https://github.com/r-lib/tree-sitter-r"
rev = "a0d3e3307489c3ca54da8c7b5b4e0c5f5fd6953a"

```
