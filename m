From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "kdePackages.kglobalacceld: hack around ksycoca breakage"
Date: Tue, 09 Apr 2024 05:29:08 +0000
Message-ID: <302755.patch.8a71147d5463@nixpkgs.nixlore.dev>
In-Reply-To: <302755@nixpkgs.nixlore.dev>
References: <302755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302755/commits/8a71147d5463d96e8a8759571e2a5d44ecc3e600
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/kglobalacceld/default.nix          |  5 -----
 .../kglobalacceld/dont-delete-shortcuts.patch      | 14 --------------
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch

diff --git a/pkgs/kde/plasma/kglobalacceld/default.nix b/pkgs/kde/plasma/kglobalacceld/default.nix
index 495392430e17..caafb6c91347 100644
--- a/pkgs/kde/plasma/kglobalacceld/default.nix
+++ b/pkgs/kde/plasma/kglobalacceld/default.nix
@@ -1,9 +1,4 @@
 {mkKdeDerivation}:
 mkKdeDerivation {
   pname = "kglobalacceld";
-
-  # Don't delete shortcuts when applications disappear from sycoca,
-  # because for us they sometimes do.
-  # FIXME: make them actually not do that instead.
-  patches = [./dont-delete-shortcuts.patch];
 }
diff --git a/pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch b/pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch
deleted file mode 100644
index 497217616ef9..000000000000
--- a/pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/globalshortcutsregistry.cpp b/src/globalshortcutsregistry.cpp
-index 3cbaded..9adcf38 100644
---- a/src/globalshortcutsregistry.cpp
-+++ b/src/globalshortcutsregistry.cpp
-@@ -909,7 +909,8 @@ void GlobalShortcutsRegistry::refreshServices()
-             return false;
-         }
- 
--        return true;
-+        qCDebug(KGLOBALACCELD) << "NIXPKGS: component" << component->uniqueName() << "disappeared, keeping shortcuts anyway";
-+        return false;
-     });
- 
-     m_components.erase(it, m_components.end());
