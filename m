From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restish: use writableTmpDirAsHomeHook and finalAttrs pattern
Date: Tue, 15 Apr 2025 16:24:11 +0000
Message-ID: <398905.patch.247b9b6598e9@nixpkgs.nixlore.dev>
In-Reply-To: <398905@nixpkgs.nixlore.dev>
References: <398905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398905/commits/247b9b6598e99b242af79f93780b32ce3db29ecc
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restish/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index 153e083f313c..0903afb9f91e 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -4,19 +4,19 @@
   buildGoModule,
   darwin,
   fetchFromGitHub,
-  restish,
   testers,
   xorg,
+  writableTmpDirAsHomeHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "restish";
   version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "danielgtaylor";
     repo = "restish";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-a0ObgFgWEsLYjGmCCi/py2PADAWJ0By+AZ4wh+Yeam4=";
   };
 
@@ -38,23 +38,25 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=main.version=${version}"
+    "-X=main.version=${finalAttrs.version}"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  passthru.tests.version = testers.testVersion {
-    package = restish;
-  };
+  passthru.tests.version =
+    (testers.testVersion {
+      package = finalAttrs.finalPackage;
+    }).overrideAttrs
+      (old: {
+        nativeBuildInputs = old.nativeBuildInputs ++ [ writableTmpDirAsHomeHook ];
+      });
 
   meta = with lib; {
     description = "CLI tool for interacting with REST-ish HTTP APIs";
     homepage = "https://rest.sh/";
-    changelog = "https://github.com/danielgtaylor/restish/releases/tag/v${version}";
+    changelog = "https://github.com/danielgtaylor/restish/releases/tag/v${finalAttrs.version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "restish";
   };
-}
+})
