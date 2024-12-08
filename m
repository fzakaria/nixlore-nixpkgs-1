From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msecli: fix fhsenv version
Date: Sun, 08 Dec 2024 11:19:44 +0000
Message-ID: <363178.patch.099ba0047eb9@nixpkgs.nixlore.dev>
In-Reply-To: <363178@nixpkgs.nixlore.dev>
References: <363178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363178/commits/099ba0047eb9355e06477bda80d3ee2645e982dc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msecli/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
index 6a2991f90ec4..ada844bb1d00 100644
--- a/pkgs/by-name/ms/msecli/package.nix
+++ b/pkgs/by-name/ms/msecli/package.nix
@@ -16,7 +16,10 @@ let
     hash = "sha256-IszdD/9fAh+JA26bSR1roXSo8LDU/rf4CuRI3HjU1xc=";
   };
 
-  buildEnv = buildFHSEnv { name = "msecli-buildEnv"; };
+  buildEnv = buildFHSEnv {
+    pname = "msecli-buildEnv";
+    inherit version;
+  };
 in
 stdenv.mkDerivation {
   inherit pname version src;
@@ -39,7 +42,7 @@ stdenv.mkDerivation {
 
     # ignore the exit code as the installer
     # fails at optional steps due to read only FHS
-    ${buildEnv}/bin/${buildEnv.name} -c "./${src.name} --mode unattended --prefix bin || true"
+    ${buildEnv}/bin/${buildEnv.pname} -c "./${src.name} --mode unattended --prefix bin || true"
 
     runHook postbuild
   '';
