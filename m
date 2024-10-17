From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackges.coqutil: fix defaultVersion
Date: Thu, 17 Oct 2024 01:04:18 +0000
Message-ID: <349174.patch.a3dcd5276b99@nixpkgs.nixlore.dev>
In-Reply-To: <349174@nixpkgs.nixlore.dev>
References: <349174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349174/commits/a3dcd5276b9920dd9bf6cacff7ccb621b346d65d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coqutil/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/coq-modules/coqutil/default.nix b/pkgs/development/coq-modules/coqutil/default.nix
index a1a3d88c1ea0..ceac4b17b4c6 100644
--- a/pkgs/development/coq-modules/coqutil/default.nix
+++ b/pkgs/development/coq-modules/coqutil/default.nix
@@ -11,17 +11,9 @@ mkCoqDerivation {
   owner = "mit-plv";
 
   inherit version;
-  defaultVersion =
-    with lib.versions;
-    lib.switch coq.version [
-      {
-        case = range "8.11" "8.20";
-        out = "0.0.6";
-      }
-      {
-        case = range "8.11" "8.20";
-        out = "0.0.5";
-      }
+  defaultVersion = with lib.versions; lib.switch coq.version [
+      { case = range "8.18" "8.20"; out = "0.0.6"; }
+      { case = range "8.17" "8.20"; out = "0.0.5"; }
     ] null;
 
   releaseRev = v: "v${v}";
