From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openrazer-daemon: move deps to correct attributes
Date: Fri, 21 Jun 2024 15:23:20 +0000
Message-ID: <321545.patch.dbd2a11dfddd@nixpkgs.nixlore.dev>
In-Reply-To: <321545@nixpkgs.nixlore.dev>
References: <321545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321545/commits/dbd2a11dfdddb2f4e2e9cf13bb7c58b775052b55
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e87e55595031aad7369a8f21086a0b5ad168588)
---
 pkgs/development/python-modules/openrazer/daemon.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
index 05f7ee5ed48d..e2fd6cae9e71 100644
--- a/pkgs/development/python-modules/openrazer/daemon.nix
+++ b/pkgs/development/python-modules/openrazer/daemon.nix
@@ -33,17 +33,16 @@ buildPythonPackage (common // {
       --replace-fail "plugdev" "openrazer"
   '';
 
-  nativeBuildInputs = [ setuptools wrapGAppsNoGuiHook ];
+  nativeBuildInputs = [ setuptools wrapGAppsNoGuiHook gobject-introspection ];
 
   buildInputs = [
     glib
+    gtk3
   ];
 
   propagatedBuildInputs = [
     daemonize
     dbus-python
-    gobject-introspection
-    gtk3
     pygobject3
     pyudev
     setproctitle
