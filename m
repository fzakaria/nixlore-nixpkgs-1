From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul: 1.18.2 -> 1.18.3
Date: Sat, 20 Jul 2024 15:06:03 +0000
Message-ID: <328681.patch.0b7bf3b34739@nixpkgs.nixlore.dev>
In-Reply-To: <328681@nixpkgs.nixlore.dev>
References: <328681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328681/commits/0b7bf3b34739aeeb79ad25199cf8e1203d25dfde
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/consul/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index edc3db672bd6..97fc61565616 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "consul";
-  version = "1.18.2";
+  version = "1.18.3";
 
   # Note: Currently only release tags are supported, because they have the Consul UI
   # vendored. See
@@ -21,8 +21,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-9feeWsCAZKip+AYUJTCcqFOTfxsUFMzTRqHjo/Pptho=";
+    rev = "refs/tags/ent-changelog-${version}";
+    hash = "sha256-WDdo7p4wWfXJat1AV5pTZ4/HaEXsxBqjJG7ESA2C76s=";
   };
 
   # This corresponds to paths with package main - normally unneeded but consul
@@ -32,7 +32,12 @@ buildGoModule rec {
     "connect/certgen"
   ];
 
-  vendorHash = "sha256-bBc3qgPUOmR8c/sFyiskePKLKjHTQcWVTLY6esFIRTc=";
+  vendorHash = "sha256-E0nmqBfM8qnUqqZYcSoPcrlXsOXVAir8W+N8F/PpWy0=";
+
+  postPatch = ''
+    # override dev version from release tag
+    echo ${version} > version/VERSION
+  '';
 
   doCheck = false;
 
@@ -47,7 +52,12 @@ buildGoModule rec {
       inherit (nixosTests) consul;
     };
 
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "-vr"
+        "ent-changelog-(1.18.*)"
+      ];
+    };
   };
 
   meta = with lib; {
