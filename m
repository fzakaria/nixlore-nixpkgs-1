From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package.nix / recipes
Date: Tue, 12 Dec 2023 17:49:04 +0000
Message-ID: <295027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295027
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

Overriding after a callPackage is often fragile and error prone. Many use cases like cross-compiling or complex multi-layered derivations are difficult to use write after the callPackage. The idea is to expose the pkg-fun/recipe/pacakge.nix directly as the function that it is. This is often done by people doing an `import (path + "/pkgs/misc/tools/path-to-somewhere/default.nix)`, but that makes the filesystem an API and has problems with pkgs/by-name.

**Goal**

Expose the original function directly. This can be done in the package set standardization effort, in the flake itself (top-level "recipes" output also solves the "system" problem and various re-use mechanisms).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295027
