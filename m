From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add basic test case.
Date: Sat, 02 Nov 2024 10:32:09 +0000
Message-ID: <353081.patch.70ad06e7ab23@nixpkgs.nixlore.dev>
In-Reply-To: <353081@nixpkgs.nixlore.dev>
References: <353081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353081/commits/70ad06e7ab235edcc59be7dc5eb1deb7e3b9c3fb
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/tests/formats.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 5f6f3b93e280..d3f26f681839 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -145,6 +145,19 @@ in runBuildTests {
     '';
   };
 
+  yamlMultidoc = shouldPass {
+    format = formats.yaml {multidoc = true;};
+    input = [1 2 3];
+    expected = ''
+      ---
+      1
+      ---
+      2
+      ---
+      3
+    '';
+  };
+
   iniAtoms = shouldPass {
     format = formats.ini {};
     input = {
