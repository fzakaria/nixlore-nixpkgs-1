From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: migrate packages to pkgs/by-name, take 1
Date: Fri, 08 Nov 2024 16:31:16 +0000
Message-ID: <354531.patch.571c71e6f73a@nixpkgs.nixlore.dev>
In-Reply-To: <354531@nixpkgs.nixlore.dev>
References: <354531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354531/commits/571c71e6f73af34a229414f51585738894211408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are migrating packages that meet below requirements:

1. using `callPackage`
2. called path is a directory
3. overriding set is empty (`{ }`)
4. not containing path expressions other than relative path (to
makenixpkgs-vet happy)
5. not referenced by nix files outside of the directory, other
than`pkgs/top-level/all-packages.nix`
6. not referencing nix files outside of the directory
7. not referencing `default.nix` (since it's changed to `package.nix`)
8. `outPath` doesn't change after migration

The tool is here: https://github.com/Aleksanaa/by-name-migrate.
---
[nixlore: this commit changes 22287 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/571c71e6f73af34a229414f51585738894211408.patch
