From: "Natsu Kagami" <nki@nkagami.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isolate: Add additional outputs included in v2
Date: Fri, 19 Apr 2024 14:35:51 +0000
Message-ID: <305321.patch.d21f7e2e903d@nixpkgs.nixlore.dev>
In-Reply-To: <305321@nixpkgs.nixlore.dev>
References: <305321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305321/commits/d21f7e2e903d9921b01db80f9e20f175e65c778f
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Since v2, isolate comes with `isolate-cg-keeper`, which is supposed to run as a systemd daemon.
  - This requires `libsystemd`, so it was included. (sd-notify is the only dependency)
  - Relevant systemd service files are also installed
- Also include `isolate-check-environment` script.
---
 pkgs/tools/security/isolate/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/isolate/default.nix b/pkgs/tools/security/isolate/default.nix
index b745af75d8b7..0c405e923a3f 100644
--- a/pkgs/tools/security/isolate/default.nix
+++ b/pkgs/tools/security/isolate/default.nix
@@ -3,6 +3,8 @@
 , fetchFromGitHub
 , asciidoc
 , libcap
+, systemdLibs
+, pkg-config
 , installShellFiles
 }:
 
@@ -20,21 +22,21 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     asciidoc
     installShellFiles
+    pkg-config
   ];
 
   buildInputs = [
     libcap.dev
-  ];
-
-  buildFlags = [
-    "isolate"
-    "isolate.1"
+    systemdLibs.dev
   ];
 
   installPhase = ''
     runHook preInstall
 
     install -Dm755 ./isolate $out/bin/isolate
+    install -Dm755 ./isolate-cg-keeper $out/bin/isolate-cg-keeper
+    install -Dm755 ./isolate-check-environment $out/bin/isolate-check-environment
+    install -Dm644 ./systemd/* -t $out/lib/systemd/system/
     installManPage isolate.1
 
     runHook postInstall
