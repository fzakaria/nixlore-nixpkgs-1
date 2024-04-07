From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kglobalacceld: hack around ksycoca breakage
Date: Sun, 07 Apr 2024 05:43:23 +0000
Message-ID: <302271.patch.3e0c3437d6a6@nixpkgs.nixlore.dev>
In-Reply-To: <302271@nixpkgs.nixlore.dev>
References: <302271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302271/commits/3e0c3437d6a696401f91dd6817a8d14ac18e3744
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not great, but at least it'll get people's systems more usable again.
---
 pkgs/kde/plasma/kglobalacceld/default.nix          |  5 +++++
 .../kglobalacceld/dont-delete-shortcuts.patch      | 14 ++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch

diff --git a/pkgs/kde/plasma/kglobalacceld/default.nix b/pkgs/kde/plasma/kglobalacceld/default.nix
index caafb6c91347..495392430e17 100644
--- a/pkgs/kde/plasma/kglobalacceld/default.nix
+++ b/pkgs/kde/plasma/kglobalacceld/default.nix
@@ -1,4 +1,9 @@
 {mkKdeDerivation}:
 mkKdeDerivation {
   pname = "kglobalacceld";
+
+  # Don't delete shortcuts when applications disappear from sycoca,
+  # because for us they sometimes do.
+  # FIXME: make them actually not do that instead.
+  patches = [./dont-delete-shortcuts.patch];
 }
diff --git a/pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch b/pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch
new file mode 100644
index 000000000000..497217616ef9
--- /dev/null
+++ b/pkgs/kde/plasma/kglobalacceld/dont-delete-shortcuts.patch
@@ -0,0 +1,14 @@
+diff --git a/src/globalshortcutsregistry.cpp b/src/globalshortcutsregistry.cpp
+index 3cbaded..9adcf38 100644
+--- a/src/globalshortcutsregistry.cpp
++++ b/src/globalshortcutsregistry.cpp
+@@ -909,7 +909,8 @@ void GlobalShortcutsRegistry::refreshServices()
+             return false;
+         }
+ 
+-        return true;
++        qCDebug(KGLOBALACCELD) << "NIXPKGS: component" << component->uniqueName() << "disappeared, keeping shortcuts anyway";
++        return false;
+     });
+ 
+     m_components.erase(it, m_components.end());
