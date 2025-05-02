From: "Dominik Gleich" <dominikgleich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrazer-daemon: Add missing dependency
Date: Fri, 02 May 2025 23:51:11 +0000
Message-ID: <403786.patch.a49872dd4cb7@nixpkgs.nixlore.dev>
In-Reply-To: <403786@nixpkgs.nixlore.dev>
References: <403786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403786/commits/a49872dd4cb781cf01a53496421680c09374190f
X-GitHub-Login: thegleich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openrazer/daemon.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
index a6a089bd2845..92d240f46a63 100644
--- a/pkgs/development/python-modules/openrazer/daemon.nix
+++ b/pkgs/development/python-modules/openrazer/daemon.nix
@@ -13,6 +13,7 @@
   wrapGAppsNoGuiHook,
   notify2,
   glib,
+  libnotify,
 }:
 
 let
@@ -56,6 +57,7 @@ buildPythonPackage (
       pyudev
       setproctitle
       notify2
+      libnotify
     ];
 
     postInstall = ''
