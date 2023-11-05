From: "dotemup" <fireworkskid08@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridtracker: update version, add maintainer
Date: Sun, 05 Nov 2023 22:48:24 +0000
Message-ID: <265742.patch.82547fe7d4fc@nixpkgs.nixlore.dev>
In-Reply-To: <265742@nixpkgs.nixlore.dev>
References: <265742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265742/commits/82547fe7d4fccb462975d7b577e00079d70894f9
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gridtracker/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/gridtracker/default.nix b/pkgs/applications/radio/gridtracker/default.nix
index d909751969c7..a3ac6b25a540 100644
--- a/pkgs/applications/radio/gridtracker/default.nix
+++ b/pkgs/applications/radio/gridtracker/default.nix
@@ -1,14 +1,20 @@
-{ lib, stdenv, fetchFromGitLab, nix-update-script, nwjs, wrapGAppsHook }:
+{ lib,
+  stdenv,
+  fetchFromGitLab,
+  nix-update-script,
+  nwjs,
+  wrapGAppsHook
+}:
 
 stdenv.mkDerivation rec {
   pname = "gridtracker";
-  version = "1.23.0402";
+  version = "1.23.1019";
 
   src = fetchFromGitLab {
     owner = "gridtracker.org";
     repo = "gridtracker";
     rev = "v${version}";
-    sha256 = "sha256-6SQuFN8Fi0fbWCYrQIIeSaXR2haI7uux4txCPKEoJvo=";
+    sha256 = "sha256-rihusdMt5MElsMh+Q3gbmiwBmWe/9NVjlfE1uMvl5ss=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
@@ -38,6 +44,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gridtracker.org";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ melling ];
+    maintainers = with maintainers; [ melling dotemup ];
   };
 }
