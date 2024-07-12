From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] go-ios: 1.0.121 -> 1.0.143
Date: Fri, 12 Jul 2024 19:30:56 +0000
Message-ID: <326636.patch.feeb0d3695e7@nixpkgs.nixlore.dev>
In-Reply-To: <326636@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636/commits/feeb0d3695e74c8434570dd6b6eb80ad856d1c14
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/go-ios/default.nix | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/go-ios/default.nix b/pkgs/tools/misc/go-ios/default.nix
index 0cf946ae43e5..f26665835bce 100644
--- a/pkgs/tools/misc/go-ios/default.nix
+++ b/pkgs/tools/misc/go-ios/default.nix
@@ -2,27 +2,34 @@
 , buildGoModule
 , fetchFromGitHub
 , nix-update-script
+, pkg-config
+, libusb1
 }:
 
 buildGoModule rec {
   pname = "go-ios";
-  version = "1.0.121";
+  version = "1.0.143";
 
   src = fetchFromGitHub {
     owner = "danielpaulus";
     repo = "go-ios";
     rev = "v${version}";
-    sha256 = "sha256-zWaEtfxrJYaROQ05nBQvM5fiIRSG+hCecU+BVnpIuck=";
+    sha256 = "sha256-6RiKyhV5y6lOrhfZezSB2m/l17T3bHYaYRhsMf04wT8=";
   };
 
-  vendorHash = "sha256-0Wi9FCTaOD+kzO5cRjpqbXHqx5UAKSGu+hc9bpj+PWo=";
+  proxyVendor = true;
+  vendorHash = "sha256-GfVHAOlN2tL21ILQYPw/IaYQZccxitjHGQ09unfHcKg=";
 
   excludedPackages = [
     "restapi"
   ];
 
-  checkFlags = [
-    "-tags=fast"
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libusb1
   ];
 
   postInstall = ''
@@ -30,6 +37,16 @@ buildGoModule rec {
     mv $out/bin/go-ios $out/bin/ios
   '';
 
+  # skips all the integration tests (requires iOS device) (`-tags=fast`)
+  # as well as tests that requires networking
+  checkFlags = let
+    skippedTests = [
+      "TestWorksWithoutProxy"
+      "TestUsesProxy"
+    ];
+  in [ "-tags=fast" ]
+  ++ [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
