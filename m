From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] handbrake: detach basic-conversion test
Date: Wed, 03 Jul 2024 21:29:14 +0000
Message-ID: <324418.patch.9d83dc2c4654@nixpkgs.nixlore.dev>
In-Reply-To: <324418@nixpkgs.nixlore.dev>
References: <324418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324418/commits/9d83dc2c465475bbafbc498e5f95e01e67685de6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix         | 26 ++++++-----------
 .../handbrake/tests/001-basic-conversion.nix  | 28 +++++++++++++++++++
 2 files changed, 37 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/ha/handbrake/tests/001-basic-conversion.nix

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 34ad37b62913..20fb695d38e7 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -241,24 +241,16 @@ let
       # for convenience
       inherit ffmpeg-hb x265-hb;
 
-      tests.basic-conversion =
-        let
-          # Big Buck Bunny example, licensed under CC Attribution 3.0.
-          testMkv = fetchurl {
-            url = "https://github.com/Matroska-Org/matroska-test-files/blob/cf0792be144ac470c4b8052cfe19bb691993e3a2/test_files/test1.mkv?raw=true";
-            sha256 = "1hfxbbgxwfkzv85pvpvx55a72qsd0hxjbm9hkl5r3590zw4s75h9";
-          };
-        in
-        runCommand "${self.pname}-${self.version}-basic-conversion" { nativeBuildInputs = [ self ]; } ''
-          mkdir -p $out
-          cd $out
-          HandBrakeCLI -i ${testMkv} -o test.mp4 -e x264 -q 20 -B 160
-          test -e test.mp4
-          HandBrakeCLI -i ${testMkv} -o test.mkv -e x264 -q 20 -B 160
-          test -e test.mkv
-        '';
+      tests = {
+        version = testers.testVersion {
+          package = self;
+          command = "HandBrakeCLI --version";
+        };
 
-      tests.version = testers.testVersion { package = self; command = "HandBrakeCLI --version"; };
+        basic-conversion = callPackage ./tests/001-basic-conversion.nix {
+          handbrake = self;
+        };
+      };
     };
 
     meta = with lib; {
diff --git a/pkgs/by-name/ha/handbrake/tests/001-basic-conversion.nix b/pkgs/by-name/ha/handbrake/tests/001-basic-conversion.nix
new file mode 100644
index 000000000000..e97e90ecca60
--- /dev/null
+++ b/pkgs/by-name/ha/handbrake/tests/001-basic-conversion.nix
@@ -0,0 +1,28 @@
+{
+  fetchurl,
+  handbrake,
+  runCommand,
+}:
+
+let
+  # Big Buck Bunny example, licensed under CC Attribution 3.0.
+  testMkv = fetchurl {
+    url = "https://github.com/Matroska-Org/matroska-test-files/blob/cf0792be144ac470c4b8052cfe19bb691993e3a2/test_files/test1.mkv?raw=true";
+    hash = "sha256-CZajCf8glZELnTDVJTsETWNxVCl9330L2n863t9a3cE=";
+  };
+in
+runCommand
+  "${handbrake.pname}-${handbrake.version}-basic-conversion"
+  {
+    nativeBuildInputs = [
+      handbrake
+    ];
+  }
+  ''
+    mkdir -p $out
+    cd $out
+    HandBrakeCLI -i ${testMkv} -o test.mp4 -e x264 -q 20 -B 160
+    test -e test.mp4
+    HandBrakeCLI -i ${testMkv} -o test.mkv -e x264 -q 20 -B 160
+    test -e test.mkv
+  ''
