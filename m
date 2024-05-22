From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.bluedevil: the tarball is fixed
Date: Wed, 22 May 2024 09:06:36 +0000
Message-ID: <313611.patch.32fd9eb65927@nixpkgs.nixlore.dev>
In-Reply-To: <313611@nixpkgs.nixlore.dev>
References: <313611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313611/commits/32fd9eb65927828e296ae935e2ac8cbb4a43dfa9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/generated/sources/plasma.json |  6 +++---
 pkgs/kde/plasma/bluedevil/default.nix  | 14 +-------------
 2 files changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 5ff7a54f873b..a33d287efa95 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,8 +1,8 @@
 {
   "bluedevil": {
-    "version": "6.0.5",
-    "url": "mirror://kde/stable/plasma/6.0.5/bluedevil-6.0.5.tar.xz",
-    "hash": "sha256-mJHTxteC62ofaevsRO0PSG8sfrkKIUOU0rbMbq/1psc="
+    "version": "6.0.5.1",
+    "url": "mirror://kde/stable/plasma/6.0.5/bluedevil-6.0.5.1.tar.xz",
+    "hash": "sha256-Zvzi1J9qxxa1UeMDD47T9xvuwEKNofma9+lZvJD1POI="
   },
   "breeze": {
     "version": "6.0.5",
diff --git a/pkgs/kde/plasma/bluedevil/default.nix b/pkgs/kde/plasma/bluedevil/default.nix
index 8d6f01a2e13b..993d121d1f37 100644
--- a/pkgs/kde/plasma/bluedevil/default.nix
+++ b/pkgs/kde/plasma/bluedevil/default.nix
@@ -1,21 +1,9 @@
 {
   mkKdeDerivation,
-  fetchFromGitLab,
-  sources,
   shared-mime-info,
 }:
-mkKdeDerivation rec {
+mkKdeDerivation {
   pname = "bluedevil";
 
-  # Upstream tarball is broken, so fetch from Invent temporarily.
-  # FIXME: remove in next release.
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "plasma";
-    repo = "bluedevil";
-    rev = "v${sources.${pname}.version}";
-    hash = "sha256-3scHXPZ6dSWa2yea89R1u4jbkr6IFP6jvTLEC4O5uYY=";
-  };
-
   extraNativeBuildInputs = [shared-mime-info];
 }
