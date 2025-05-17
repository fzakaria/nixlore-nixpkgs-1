From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cutter: 2.3.4 -> 2.4.1 https://github.com/rizinorg/cutter/releases/tag/v2.4.1
Date: Sat, 17 May 2025 20:17:17 +0000
Message-ID: <408117.patch.08a3f21a5f62@nixpkgs.nixlore.dev>
In-Reply-To: <408117@nixpkgs.nixlore.dev>
References: <408117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408117/commits/08a3f21a5f6265dbfcc9f71c663a460acf49a65c
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rizin/cutter.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
index 213894fa62e3..86d7c2dd36d4 100644
--- a/pkgs/development/tools/analysis/rizin/cutter.nix
+++ b/pkgs/development/tools/analysis/rizin/cutter.nix
@@ -25,24 +25,16 @@
 let
   cutter = stdenv.mkDerivation rec {
     pname = "cutter";
-    version = "2.3.4";
+    version = "2.4.1";
 
     src = fetchFromGitHub {
       owner = "rizinorg";
       repo = "cutter";
       rev = "v${version}";
-      hash = "sha256-TSEi1mXVvvaGo4koo3EnN/veXPUHF747g+gifnl4IDQ=";
+      hash = "sha256-fNOznaFzWJ4Dve9U1+E4xPaznnyxae2jHNaBCdJzDyQ=";
       fetchSubmodules = true;
     };
 
-    patches = [
-      # https://github.com/rizinorg/cutter/issues/3384
-      (fetchpatch {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/rz-cutter/-/raw/f736a5709c0b4711760f8242fa77eeaf178c0302/pyside-6.8.patch";
-        hash = "sha256-k1Bn6tCNkbE9r5QLfJTBg1zZZU9R7fG1tyfPgSJyQgg=";
-      })
-    ];
-
     nativeBuildInputs = [
       cmake
       pkg-config
