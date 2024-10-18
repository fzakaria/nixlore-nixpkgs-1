From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpscorrelate: 2.1 -> 2.2
Date: Fri, 18 Oct 2024 14:13:40 +0000
Message-ID: <349545.patch.1306e829f202@nixpkgs.nixlore.dev>
In-Reply-To: <349545@nixpkgs.nixlore.dev>
References: <349545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349545/commits/1306e829f2020552924bee72ebbce8a32d327804
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpscorrelate/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gp/gpscorrelate/package.nix b/pkgs/by-name/gp/gpscorrelate/package.nix
index bb72042c21c5..d9801f5d704c 100644
--- a/pkgs/by-name/gp/gpscorrelate/package.nix
+++ b/pkgs/by-name/gp/gpscorrelate/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gpscorrelate";
-  version = "2.1";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "dfandrich";
     repo = "gpscorrelate";
     rev = version;
-    hash = "sha256-1t9XUY12hVaUNOg785dMJCiaMMCI2XCcif1DkKYXOoo=";
+    hash = "sha256-H1kqOzL79/Y1kHVEQ5y9JRWTDCBMbtEPo75drm8+7Qo=";
   };
 
   nativeBuildInputs = [
@@ -48,11 +48,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  preCheck = ''
-    # https://github.com/dfandrich/gpscorrelate/issues/29
-    rm tests/data/test005.*
-  '';
-
   installTargets = [ "install" "install-po" "install-desktop-file" ];
 
   meta = with lib; {
