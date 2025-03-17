From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_coqPackages.jasmin:_2024.07.2_=E2=86=92_2024.07.3?=
Date: Mon, 17 Mar 2025 15:32:41 +0000
Message-ID: <390699.patch.e4ebc552422b@nixpkgs.nixlore.dev>
In-Reply-To: <390699@nixpkgs.nixlore.dev>
References: <390699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390699/commits/e4ebc552422bcf9875e352e1d727414796d47686
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/jasmin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index 6b143bbd8d51..b687f4c20e87 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -16,11 +16,12 @@ mkCoqDerivation {
   defaultVersion =
     with lib.versions;
     lib.switch [ coq.version mathcomp.version ] [
-      { cases = [ (range "8.18" "8.20") (range "2.2" "2.3") ];
-        out = "2024.07.2"; }
+      { cases = [ (range "8.19" "8.20") (range "2.2" "2.3") ]; out = "2024.07.3"; }
+      { cases = [ (isEq "8.18") (isEq "2.2") ]; out = "2024.07.2"; }
     ] null;
   releaseRev = v: "v${v}";
 
+  release."2024.07.3".sha256 = "sha256-n/X8d7ILuZ07l24Ij8TxbQzAG7E8kldWFcUI65W4r+c=";
   release."2024.07.2".sha256 = "sha256-aF8SYY5jRxQ6iEr7t6mRN3BEmIDhJ53PGhuZiJGB+i8=";
 
   propagatedBuildInputs = [
