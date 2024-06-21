From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openrazer-daemon: Fix typelib error
Date: Fri, 21 Jun 2024 15:23:19 +0000
Message-ID: <321545.patch.2c2a86333271@nixpkgs.nixlore.dev>
In-Reply-To: <321545@nixpkgs.nixlore.dev>
References: <321545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321545/commits/2c2a863332712192cff6bf3409058fbe7244e42c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ImportError: cannot import name GLib, introspection typelib not found`

(cherry picked from commit 43cdb75ca3f0bac2ce1485c9936cb13e193efd01)
---
 pkgs/development/python-modules/openrazer/daemon.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
index 6fafcec4a38b..05f7ee5ed48d 100644
--- a/pkgs/development/python-modules/openrazer/daemon.nix
+++ b/pkgs/development/python-modules/openrazer/daemon.nix
@@ -12,6 +12,7 @@
   setuptools,
   wrapGAppsNoGuiHook,
   notify2,
+  glib
 }:
 
 let
@@ -34,6 +35,10 @@ buildPythonPackage (common // {
 
   nativeBuildInputs = [ setuptools wrapGAppsNoGuiHook ];
 
+  buildInputs = [
+    glib
+  ];
+
   propagatedBuildInputs = [
     daemonize
     dbus-python
