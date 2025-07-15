From: "Eric Bell" <mail@ericbell.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-mpv-shim: 1.11.0 -> 1.11.0-unstable-2025-03-17 Updated plex-mpv-shim to follow latest master commit for cafile error patch.
Date: Tue, 15 Jul 2025 17:12:04 +0000
Message-ID: <425508.patch.0399770512e3@nixpkgs.nixlore.dev>
In-Reply-To: <425508@nixpkgs.nixlore.dev>
References: <425508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425508/commits/0399770512e352f82eec025b484305bb939e5319
X-GitHub-Login: Orbsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/plex-mpv-shim/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
index fc5d1b0ffbac..71d3750bc574 100644
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ b/pkgs/applications/video/plex-mpv-shim/default.nix
@@ -16,24 +16,16 @@
 
 buildPythonApplication rec {
   pname = "plex-mpv-shim";
-  version = "1.11.0";
+  version = "1.11.0-unstable-2025-03-17";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "iwalton3";
     repo = pname;
-    tag = "v${version}";
-    sha256 = "sha256-hUGKOJEDZMK5uhHoevFt1ay6QQEcoN4F8cPxln5uMRo=";
+    rev = "fb1f1f3325285e33f9ce3425e9361f5f99277d9a"; # Fetch from this commit to include fixes for python library issues. Should be reverted to release 1.12.0
+    hash = "sha256-tk+bIS93Y726sbrRXEyS7+4ku+g40Z7Aj0++wItjW2s=";
   };
 
-  patches = [
-    # pull in upstream commit to fix python-mpv dependency name -- remove when version > 1.11.0
-    (fetchpatch {
-      url = "https://github.com/iwalton3/plex-mpv-shim/commit/d8643123a8ec79216e02850b08f63b06e4e0a2ea.diff";
-      hash = "sha256-nc+vwYnAtMjVzL2fIQeTAqhf3HBseL+2pFEtv8zNUXo=";
-    })
-  ];
-
   nativeBuildInputs = [
     wrapGAppsHook3
     gobject-introspection
