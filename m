From: "Sebastian Ertel" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] maybe isEq will catch all supported versions.
Date: Fri, 26 Apr 2024 13:34:32 +0000
Message-ID: <306981.patch.facbca6352bc@nixpkgs.nixlore.dev>
In-Reply-To: <306981@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981/commits/facbca6352bc4eaf632fbb1ddd13cf3f86e71ebf
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ssprove/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
index fdb900f52311..7774ca585958 100644
--- a/pkgs/development/coq-modules/ssprove/default.nix
+++ b/pkgs/development/coq-modules/ssprove/default.nix
@@ -12,9 +12,9 @@
 
   inherit version;
   defaultVersion = with lib.versions; lib.switch [coq.coq-version mathcomp.version] [
-    { cases = ["8.19" "2.2.0" ]; out = "0.2.0"; }
-    { cases = ["8.18" "2.1.0" ]; out = "0.2.0"; }
-    { cases = ["8.17" "1.17.0"]; out = "0.1.0"; }
+    { cases = [(isEq "8.19") (isEq "2.2.0") ]; out = "0.2.0"; }
+    { cases = [(isEq "8.18") (isEq "2.1.0") ]; out = "0.2.0"; }
+    { cases = [(isEq "8.17") (isEq "1.17")]; out = "0.1.0"; }
   ] null;
 
   releaseRev = v: "v${v}";
@@ -34,7 +34,4 @@
     maintainers = [ "Theo Winterhalter" ];
   };
 
-}).overrideAttrs (o: {
-  propagatedBuildInputs = o.propagatedBuildInputs;
-#  ++ lib.optional (lib.versionAtLeast o.version "0.3.0") deriving;
 })
