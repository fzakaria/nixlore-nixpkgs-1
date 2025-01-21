From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fourmolu: init at 0.14.0.0
Date: Tue, 21 Jan 2025 18:04:17 +0000
Message-ID: <375608.patch.ece1ffd894d9@nixpkgs.nixlore.dev>
In-Reply-To: <375608@nixpkgs.nixlore.dev>
References: <375608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375608/commits/ece1ffd894d994d79dacc50cd872787d72933d7f
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fourmolu` is a configurable fork of `ormolu`, and it's one of the more
common Haskell formatters (used by `cabal-install` among other
projects). This adds a top-level derivation for it.
---
 pkgs/by-name/fo/fourmolu/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/fo/fourmolu/package.nix

diff --git a/pkgs/by-name/fo/fourmolu/package.nix b/pkgs/by-name/fo/fourmolu/package.nix
new file mode 100644
index 000000000000..fb0f938944df
--- /dev/null
+++ b/pkgs/by-name/fo/fourmolu/package.nix
@@ -0,0 +1,11 @@
+{
+  haskellPackages,
+  haskell,
+}:
+
+let
+  inherit (haskell.lib.compose)
+    justStaticExecutables
+    ;
+in
+justStaticExecutables haskellPackages.fourmolu
