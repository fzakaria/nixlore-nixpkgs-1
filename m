From: "Sebastian Ertel" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] coqPackages.mathcomp-analysis: 0.6.6 -> 0.7.0
Date: Wed, 31 Jan 2024 13:37:59 +0000
Message-ID: <285276.patch.9432f369bc41@nixpkgs.nixlore.dev>
In-Reply-To: <285276@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276/commits/9432f369bc41c0fef094d43a566e2942b6334664
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/mathcomp-analysis/default.nix | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 5cbfbdf0c6f4..50fd94fb49c2 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -9,6 +9,9 @@ let
   repo  = "analysis";
   owner = "math-comp";
 
+  release."1.0.0".sha256 = "sha256-KiXyaWB4zQ3NuXadq4BSWfoN1cIo1xiLVSN6nW03tC4=";
+  release."0.7.0".sha256 = "sha256-JwkyetXrFsFHqz8KY3QBpHsrkhmEFnrCGuKztcoen60=";
+  release."0.6.7".sha256 = "sha256-3i2PBMEwihwgwUmnS0cmrZ8s+aLPFVq/vo0aXMUaUyA=";
   release."0.6.6".sha256 = "sha256-tWtv6yeB5/vzwpKZINK9OQ0yQsvD8qu9zVSNHvLMX5Y=";
   release."0.6.5".sha256 = "sha256-oJk9/Jl1SWra2aFAXRAVfX7ZUaDfajqdDksYaW8dv8E=";
   release."0.6.1".sha256 = "sha256-1VyNXu11/pDMuH4DmFYSUF/qZ4Bo+/Zl3Y0JkyrH/r0=";
@@ -26,16 +29,19 @@ let
   release."0.2.3".sha256 = "0p9mr8g1qma6h10qf7014dv98ln90dfkwn76ynagpww7qap8s966";
 
   defaultVersion = with versions; lib.switch [ coq.version mathcomp.version ]  [
-      { cases = [ (isGe "8.17") (range "1.15.0" "1.18.0") ];     out = "0.6.6"; }
-      { cases = [ (isGe "8.14") (range "1.15.0" "1.17.0") ];     out = "0.6.5"; }
-      { cases = [ (isGe "8.14") (range "1.13.0" "1.16.0") ];     out = "0.6.1"; }
-      { cases = [ (isGe "8.14") (range "1.13" "1.15") ];         out = "0.5.2"; }
-      { cases = [ (range "8.13" "8.15") (range "1.13" "1.14") ]; out = "0.5.1"; }
-      { cases = [ (range "8.13" "8.15") (range "1.12" "1.14") ]; out = "0.3.13"; }
-      { cases = [ (range "8.11" "8.14") (range "1.12" "1.13") ]; out = "0.3.10"; }
-      { cases = [ (range "8.10" "8.12") "1.11.0" ];              out = "0.3.3"; }
-      { cases = [ (range "8.10" "8.11") "1.11.0" ];              out = "0.3.1"; }
-      { cases = [ (range "8.8"  "8.11") (range "1.8" "1.10") ];  out = "0.2.3"; }
+      { cases = [ (range "8.15" "8.19") (range "2.0.0" "2.2.0")   ]; out = "1.0.0" ; }
+      { cases = [ (range "8.15" "8.19") (range "1.17.0" "1.19.0") ]; out = "0.7.0" ; }
+      { cases = [ (range "8.14" "8.18") (range "1.13.0" "1.18.0") ]; out = "0.6.7" ; }
+      { cases = [ (isGe "8.17")         (range "1.15.0" "1.18.0") ]; out = "0.6.6" ; }
+      { cases = [ (isGe "8.14")         (range "1.15.0" "1.17.0") ]; out = "0.6.5" ; }
+      { cases = [ (isGe "8.14")         (range "1.13.0" "1.16.0") ]; out = "0.6.1" ; }
+      { cases = [ (isGe "8.14")         (range "1.13" "1.15")     ]; out = "0.5.2" ; }
+      { cases = [ (range "8.13" "8.15") (range "1.13" "1.14")     ]; out = "0.5.1" ; }
+      { cases = [ (range "8.13" "8.15") (range "1.12" "1.14")     ]; out = "0.3.13"; }
+      { cases = [ (range "8.11" "8.14") (range "1.12" "1.13")     ]; out = "0.3.10"; }
+      { cases = [ (range "8.10" "8.12") "1.11.0"                  ]; out = "0.3.3" ; }
+      { cases = [ (range "8.10" "8.11") "1.11.0"                  ]; out = "0.3.1" ; }
+      { cases = [ (range "8.8"  "8.11") (range "1.8" "1.10")      ]; out = "0.2.3" ; }
     ] null;
 
   # list of analysis packages sorted by dependency order
