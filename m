From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quartus-prime-lite: run tests with NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD=1
Date: Mon, 29 Apr 2024 19:08:51 +0000
Message-ID: <307812.patch.bb678e235f77@nixpkgs.nixlore.dev>
In-Reply-To: <307812@nixpkgs.nixlore.dev>
References: <307812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307812/commits/bb678e235f77fd0c72e204a20b5595d09cc9b317
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent the reproducible build code path from regressing. Also adapt
the buildSof test to output the hash of the build artifact, so it's easy
to verify that the build is reproducible:

  $ NIXPKGS_ALLOW_UNFREE=1 nix-build -A quartus-prime-lite.tests.buildSof
  $ NIXPKGS_ALLOW_UNFREE=1 nix-build -A quartus-prime-lite.tests.buildSof --check
---
 .../applications/editors/quartus-prime/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index 8358bb7f160c..a5d39818639e 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -150,6 +150,7 @@ in buildFHSEnv rec {
     tests = {
       buildSof = runCommand "quartus-prime-lite-test-build-sof"
         { nativeBuildInputs = [ quartus-prime-lite ];
+          env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
         }
         ''
           cat >mydesign.vhd <<EOF
@@ -177,12 +178,15 @@ in buildFHSEnv rec {
               exit 1
           fi
 
-          touch "$out"
+          sha1sum mydesign.sof > "$out"
         '';
-      questaEncryptedModel = runCommand "quartus-prime-lite-test-questa-encrypted-model" {} ''
-        "${quartus-prime-lite}/bin/vlog" "${quartus-prime-lite.unwrapped}/questa_fse/intel/verilog/src/arriav_atoms_ncrypt.v"
-        touch "$out"
-      '';
+        questaEncryptedModel = runCommand "quartus-prime-lite-test-questa-encrypted-model"
+          { env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
+          }
+          ''
+            "${quartus-prime-lite}/bin/vlog" "${quartus-prime-lite.unwrapped}/questa_fse/intel/verilog/src/arriav_atoms_ncrypt.v"
+            touch "$out"
+          '';
     };
   };
 
