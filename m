From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimoji: move to pkgs/by-name
Date: Tue, 01 Oct 2024 20:00:21 +0000
Message-ID: <345765.patch.254a29ad41ab@nixpkgs.nixlore.dev>
In-Reply-To: <345765@nixpkgs.nixlore.dev>
References: <345765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345765/commits/254a29ad41ab3dd33c21c69518a95d74822c6462
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gimoji/default.nix | 32 -----------------------
 pkgs/by-name/gi/gimoji/package.nix        | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/misc/gimoji/default.nix
 create mode 100644 pkgs/by-name/gi/gimoji/package.nix

diff --git a/pkgs/applications/misc/gimoji/default.nix b/pkgs/applications/misc/gimoji/default.nix
deleted file mode 100644
index 02fe472ab39e..000000000000
--- a/pkgs/applications/misc/gimoji/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, darwin
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gimoji";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "zeenix";
-    repo = "gimoji";
-    rev = version;
-    hash = "sha256-X1IiDnnRXiZBL/JBDfioKc/724TnVKaEjZLrNwX5SoA=";
-  };
-
-  cargoHash = "sha256-4B+IRYnqwIqkxjRjlxER8O414Zd/8Are4fu1OxA+dWI=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.AppKit
-  ];
-
-  meta = with lib; {
-    description = "Easily add emojis to your git commit messages";
-    homepage = "https://github.com/zeenix/gimoji";
-    license = licenses.mit;
-    mainProgram = "gimoji";
-    maintainers = with maintainers; [ a-kenji ];
-  };
-}
diff --git a/pkgs/by-name/gi/gimoji/package.nix b/pkgs/by-name/gi/gimoji/package.nix
new file mode 100644
index 000000000000..02fe472ab39e
--- /dev/null
+++ b/pkgs/by-name/gi/gimoji/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gimoji";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "zeenix";
+    repo = "gimoji";
+    rev = version;
+    hash = "sha256-X1IiDnnRXiZBL/JBDfioKc/724TnVKaEjZLrNwX5SoA=";
+  };
+
+  cargoHash = "sha256-4B+IRYnqwIqkxjRjlxER8O414Zd/8Are4fu1OxA+dWI=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.AppKit
+  ];
+
+  meta = with lib; {
+    description = "Easily add emojis to your git commit messages";
+    homepage = "https://github.com/zeenix/gimoji";
+    license = licenses.mit;
+    mainProgram = "gimoji";
+    maintainers = with maintainers; [ a-kenji ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1092ee05faff..5f77cbab5f3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16779,8 +16779,6 @@ with pkgs;
 
   gimme-aws-creds = callPackage ../tools/admin/gimme-aws-creds { };
 
-  gimoji = callPackage ../applications/misc/gimoji { };
-
   guile_1_8 = callPackage ../development/interpreters/guile/1.8.nix { };
 
   # Needed for autogen
