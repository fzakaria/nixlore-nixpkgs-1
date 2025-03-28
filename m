From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/by-name: remove implicit attribute section
Date: Fri, 28 Mar 2025 17:55:49 +0000
Message-ID: <394064.patch.07f2720bce39@nixpkgs.nixlore.dev>
In-Reply-To: <394064@nixpkgs.nixlore.dev>
References: <394064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394064/commits/07f2720bce396d640a0ee9aac12c77888011226a
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/README.md | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index d19495730995..fa14fb871973 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -51,31 +51,6 @@ nix-build -A some-package
 
 See the [general package conventions](../README.md#conventions) for more information on package definitions.
 
-### Changing implicit attribute defaults
-
-The above expression is called using these arguments by default:
-```nix
-{
-  lib = pkgs.lib;
-  stdenv = pkgs.stdenv;
-  libbar = pkgs.libbar;
-}
-```
-
-But the package might need `pkgs.libbar_2` instead.
-While the function could be changed to take `libbar_2` directly as an argument,
-this would change the `.override` interface, breaking code like `.override { libbar = ...; }`.
-So instead it is preferable to use the same generic parameter name `libbar`
-and override its value in [`pkgs/top-level/all-packages.nix`](../top-level/all-packages.nix):
-
-```nix
-{
-  libfoo = callPackage ../by-name/so/some-package/package.nix {
-    libbar = libbar_2;
-  };
-}
-```
-
 ## Manual migration guidelines
 
 Most packages are still defined in `all-packages.nix` and the [category hierarchy](../README.md#category-hierarchy).
