From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] asciinema-scenario: migrate to by-name
Date: Tue, 17 Sep 2024 00:47:28 +0000
Message-ID: <342425.patch.26ca87a8478d@nixpkgs.nixlore.dev>
In-Reply-To: <342425@nixpkgs.nixlore.dev>
References: <342425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342425/commits/26ca87a8478dac8783833d9b5baf2cad51db78d6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/as/asciinema-scenario/package.nix | 24 +++++++++++++++++++
 .../tools/misc/asciinema-scenario/default.nix | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/as/asciinema-scenario/package.nix
 delete mode 100644 pkgs/tools/misc/asciinema-scenario/default.nix

diff --git a/pkgs/by-name/as/asciinema-scenario/package.nix b/pkgs/by-name/as/asciinema-scenario/package.nix
new file mode 100644
index 000000000000..99446e2ac0c2
--- /dev/null
+++ b/pkgs/by-name/as/asciinema-scenario/package.nix
@@ -0,0 +1,24 @@
+{ lib
+, rustPlatform
+, fetchCrate
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "asciinema-scenario";
+  version = "0.3.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-fnX5CIYLdFqi04PQPVIAYDGn+xXi016l8pPcIrYIhmQ=";
+  };
+
+  cargoHash = "sha256-8I3mPSJ5aXvQ88nh0SWyuTq9JSTktS2lQPrXlcvD66c=";
+
+  meta = with lib; {
+    description = "Create asciinema videos from a text file";
+    homepage = "https://github.com/garbas/asciinema-scenario/";
+    maintainers = with maintainers; [ garbas ];
+    license = with licenses; [ mit ];
+    mainProgram = "asciinema-scenario";
+  };
+}
diff --git a/pkgs/tools/misc/asciinema-scenario/default.nix b/pkgs/tools/misc/asciinema-scenario/default.nix
deleted file mode 100644
index 99446e2ac0c2..000000000000
--- a/pkgs/tools/misc/asciinema-scenario/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, rustPlatform
-, fetchCrate
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "asciinema-scenario";
-  version = "0.3.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-fnX5CIYLdFqi04PQPVIAYDGn+xXi016l8pPcIrYIhmQ=";
-  };
-
-  cargoHash = "sha256-8I3mPSJ5aXvQ88nh0SWyuTq9JSTktS2lQPrXlcvD66c=";
-
-  meta = with lib; {
-    description = "Create asciinema videos from a text file";
-    homepage = "https://github.com/garbas/asciinema-scenario/";
-    maintainers = with maintainers; [ garbas ];
-    license = with licenses; [ mit ];
-    mainProgram = "asciinema-scenario";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0af0c0366596..af9d9cbeaa72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3082,8 +3082,6 @@ with pkgs;
 
   asciinema = callPackage ../tools/misc/asciinema { };
 
-  asciinema-scenario = callPackage ../tools/misc/asciinema-scenario { };
-
   asciiquarium = callPackage ../applications/misc/asciiquarium { };
 
   ashuffle = callPackage ../applications/audio/ashuffle { };
