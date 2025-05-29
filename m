From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hotspot: Add kgraphviewer and qcustomplot
Date: Thu, 29 May 2025 16:41:05 +0000
Message-ID: <412125.patch.23c8861471c0@nixpkgs.nixlore.dev>
In-Reply-To: <412125@nixpkgs.nixlore.dev>
References: <412125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412125/commits/23c8861471c06100e5688bfa230deb91dbb1b65d
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hotspot uses them as optional dependencies for additional features.

QCustomPlot is used for the frequency tab, and KGraphViewer is used
for a call graph in the caller/callee tab.
---
 pkgs/development/tools/analysis/hotspot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
index 96a114698a64..357c593db83c 100644
--- a/pkgs/development/tools/analysis/hotspot/default.nix
+++ b/pkgs/development/tools/analysis/hotspot/default.nix
@@ -10,6 +10,7 @@
   fetchFromGitHub,
   kconfigwidgets,
   kddockwidgets,
+  kgraphviewer,
   ki18n,
   kio,
   kitemmodels,
@@ -19,6 +20,7 @@
   kwindowsystem,
   libelf,
   linuxPackages,
+  qcustomplot,
   qtbase,
   qtsvg,
   rustc-demangle,
@@ -51,6 +53,7 @@ stdenv.mkDerivation rec {
     (elfutils.override { enableDebuginfod = true; }) # perfparser needs to find debuginfod.h
     kconfigwidgets
     kddockwidgets
+    kgraphviewer
     ki18n
     kio
     kitemmodels
@@ -59,6 +62,7 @@ stdenv.mkDerivation rec {
     kparts
     kwindowsystem
     libelf
+    qcustomplot
     qtbase
     qtsvg
     rustc-demangle
