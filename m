From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yx: patch glibc out-of-bounds access
Date: Sun, 21 Jan 2024 14:20:54 +0000
Message-ID: <282599.patch.f69f394511fa@nixpkgs.nixlore.dev>
In-Reply-To: <282599@nixpkgs.nixlore.dev>
References: <282599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282599/commits/f69f394511fa16f27a69831c9e19669d1a028b05
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a small test script to try to verify correctness.

See: https://gitlab.com/tomalok/yx/-/issues/1
---
 pkgs/tools/text/yx/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/tools/text/yx/default.nix b/pkgs/tools/text/yx/default.nix
index ec308bcfbad2..635b99993b32 100644
--- a/pkgs/tools/text/yx/default.nix
+++ b/pkgs/tools/text/yx/default.nix
@@ -1,8 +1,10 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, fetchpatch
 , libyaml
 , testers
+, runCommand
 , yx
 }:
 stdenv.mkDerivation rec {
@@ -24,6 +26,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libyaml ];
 
+  patches = [
+    # https://gitlab.com/tomalok/yx/-/issues/1
+    (fetchpatch {
+      url = "https://gitlab.com/tomalok/yx/-/commit/ef93d581552cf69d9396773fc8ceb849e588980c.diff";
+      hash = "sha256-Au4s/AKKKiCB9JMl27boRth69KlPsSp/Gd7qwGfRYo4=";
+    })
+  ];
+
   doCheck = true;
 
   passthru.tests.version = testers.testVersion {
@@ -32,6 +42,17 @@ stdenv.mkDerivation rec {
     version = "v${yx.version}";
   };
 
+  passthru.tests.isssue-1-glibc-oob-read = runCommand "${pname}-isssue-1-test" { } ''
+    for i in $(seq 1 100); do
+      actual=$(printf 'a:\n- b:' | ${yx}/bin/${meta.mainProgram} a 1)
+      if [ "$actual" != b ]; then
+        echo Affected by https://gitlab.com/tomalok/yx/-/issues/1
+        exit 1
+      fi
+    done
+    touch $out
+  '';
+
   meta = with lib; {
     description = "YAML Data Extraction Tool";
     homepage = "https://gitlab.com/tomalok/yx";
