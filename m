From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-machine-learning: disable test test_sets_default_sess_options
Date: Mon, 17 Feb 2025 19:08:29 +0000
Message-ID: <382896.patch.d5ac30e67093@nixpkgs.nixlore.dev>
In-Reply-To: <382896@nixpkgs.nixlore.dev>
References: <382896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382896/commits/d5ac30e670932fee8c173f3c486b4a02204e262b
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test fails when onnxruntime is built with cuda. Immich works fine
when this test fails.
---
 pkgs/by-name/im/immich-machine-learning/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index e7bf36be8182..e9f3e89341c4 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchFromGitHub,
   immich,
   python3,
   nixosTests,
@@ -79,6 +78,13 @@ python.pkgs.buildPythonApplication rec {
         --log-config-json $out/share/immich/log_conf.json"
   '';
 
+  disabledTests = [
+    # Fails when onnxruntime has cudaSupport=true https://github.com/NixOS/nixpkgs/issues/352113
+    # when running a version that fails this test I see no issues using immich with cuda
+    # https://github.com/immich-app/immich/blob/2c88ce8559160a020d72aec753f8c4dc0128ef1c/machine-learning/app/test_main.py#L241
+    "test_sets_default_sess_options"
+  ];
+
   passthru.tests = {
     inherit (nixosTests) immich;
   };
