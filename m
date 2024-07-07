From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/by-name: document toplevel argument restrictions
Date: Sun, 07 Jul 2024 13:23:45 +0000
Message-ID: <325262.patch.7d3eb1763319@nixpkgs.nixlore.dev>
In-Reply-To: <325262@nixpkgs.nixlore.dev>
References: <325262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325262/commits/7d3eb1763319b2e1b9d5c9f11bda64475011e337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've been bitten by this at least twice, let's make sure to write it
down.
---
 pkgs/by-name/README.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index 17214ded02c4..c3863cabcb05 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -76,6 +76,17 @@ and override its value in [`pkgs/top-level/all-packages.nix`](../top-level/all-p
 }
 ```
 
+### Toplevel argument restrictions
+The list of toplevel arguments should be restricted to packages defined in the
+common nixpkgs package set, and simple `enable*` boolean flags.
+
+As the expression is being `callPackage`'ed, both newly-defined packages, as
+well as those added through the use of overlays will cause defaults to be
+overwritten in a unexpected and hard-to-debug fashion.
+
+In case you're intending to write more flexible package expressions, consider
+defining them outside `by-name`.
+
 ## Manual migration guidelines
 
 Most packages are still defined in `all-packages.nix` and the [category hierarchy](../README.md#category-hierarchy).
