From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: migrate packages to pkgs/by-name, take 1
Date: Fri, 08 Nov 2024 16:31:15 +0000
Message-ID: <354531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354531
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [RFC 140 2b] pkgs/by-name: Automated migration, take 1

We are migrating packages that meet below requirements:

1. using `callPackage`
2. called path is a directory
3. overriding set is empty (`{ }`)
4. not containing path expressions other than relative path (to make nixpkgs-vet happy)
5. not referenced by nix files outside of the directory, other than `pkgs/top-level/all-packages.nix`
6. not referencing nix files outside of the directory
7. not referencing `default.nix` (since it's changed to `package.nix`)

The tool is here: https://github.com/Aleksanaa/by-name-migrate. Try reproduce yourself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/354531
base-commit: b5f67acfbf3cb6155ab492b02690da714dbf88d2
