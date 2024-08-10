From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ijq: run nixfmt-rfc-style and modernize
Date: Sat, 10 Aug 2024 22:31:59 +0000
Message-ID: <333783.patch.d413c2bdb588@nixpkgs.nixlore.dev>
In-Reply-To: <333783@nixpkgs.nixlore.dev>
References: <333783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333783/commits/d413c2bdb588ac265f3f4ad3a15aa7098c868e40
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feedback from PR review has been applied in addition to the automated
formatting.
---
 pkgs/development/tools/ijq/default.nix | 32 +++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/ijq/default.nix b/pkgs/development/tools/ijq/default.nix
index 6c970736ac84..69514ad3c648 100644
--- a/pkgs/development/tools/ijq/default.nix
+++ b/pkgs/development/tools/ijq/default.nix
@@ -1,4 +1,12 @@
-{ buildGoModule, fetchFromSourcehut, lib, jq, installShellFiles, makeWrapper, scdoc }:
+{
+  buildGoModule,
+  fetchFromSourcehut,
+  lib,
+  jq,
+  installShellFiles,
+  makeBinaryWrapper,
+  scdoc,
+}:
 
 buildGoModule rec {
   pname = "ijq";
@@ -6,16 +14,24 @@ buildGoModule rec {
 
   src = fetchFromSourcehut {
     owner = "~gpanders";
-    repo = pname;
+    repo = "ijq";
     rev = "v${version}";
-    sha256 = "sha256-rnSpXMadZW6I+7tIYqr1Cb4z00gdREsqin/r6OXaDMA=";
+    hash = "sha256-rnSpXMadZW6I+7tIYqr1Cb4z00gdREsqin/r6OXaDMA=";
   };
 
   vendorHash = "sha256-zRa8MPWFvcoVm+LstbSAl1VY3oWMujZPjWS/ti1VXjE=";
 
-  nativeBuildInputs = [ installShellFiles makeWrapper scdoc ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+    scdoc
+  ];
 
-  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
 
   postBuild = ''
     scdoc < ijq.1.scd > ijq.1
@@ -32,6 +48,10 @@ buildGoModule rec {
     mainProgram = "ijq";
     homepage = "https://git.sr.ht/~gpanders/ijq";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ justinas mattpolzin SuperSandro2000 ];
+    maintainers = with maintainers; [
+      justinas
+      mattpolzin
+      SuperSandro2000
+    ];
   };
 }
