From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hackneyed: 0.9.1 -> 0.9.3 https://gitlab.com/Enthymeme/hackneyed-x11-cursors/-/blob/master/CHANGELOG\#L1
Date: Sat, 31 May 2025 09:47:41 +0000
Message-ID: <412632.patch.ffb4c8cb1152@nixpkgs.nixlore.dev>
In-Reply-To: <412632@nixpkgs.nixlore.dev>
References: <412632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412632/commits/ffb4c8cb1152302ff62fe17ddb554541754ccb3f
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hackneyed/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hackneyed/package.nix b/pkgs/by-name/ha/hackneyed/package.nix
index 6e63869b6077..886f68e6ccf6 100644
--- a/pkgs/by-name/ha/hackneyed/package.nix
+++ b/pkgs/by-name/ha/hackneyed/package.nix
@@ -4,23 +4,25 @@
   fetchFromGitLab,
   imagemagick,
   inkscape,
+  jq,
   xcursorgen,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "hackneyed";
-  version = "0.9.1";
+  version = "0.9.3";
 
   src = fetchFromGitLab {
     owner = "Enthymeme";
     repo = "hackneyed-x11-cursors";
     rev = version;
-    hash = "sha256-+7QtHgBuhJtQejiHeZ+QoedJo24LqSY51XRVLv9Ho2g=";
+    hash = "sha256-gq+qBYm15satH/XXK1QYDVu2L2DvZ+2aYg/wDqncwmA=";
   };
 
   nativeBuildInputs = [
     imagemagick
     inkscape
+    jq
     xcursorgen
   ];
 
@@ -33,6 +35,7 @@ stdenvNoCC.mkDerivation rec {
   makeFlags = [
     "INKSCAPE=inkscape"
     "INSTALL=install"
+    "JQ=jq"
     "PREFIX=$(out)"
     "VERBOSE=1"
     "XCURSORGEN=xcursorgen"
