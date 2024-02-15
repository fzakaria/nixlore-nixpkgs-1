From: "Alex Kretzschmar" <alexktz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] pr suggestions
Date: Thu, 15 Feb 2024 22:19:30 +0000
Message-ID: <289152.patch.750499bae8a3@nixpkgs.nixlore.dev>
In-Reply-To: <289152@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152/commits/750499bae8a3b2b86972b03d99565bf7ebcb56a0
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/figurine/package.nix | 35 ++++++++++++++++++++++++++++
 pkgs/tools/misc/figurine/default.nix | 29 -----------------------
 2 files changed, 35 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/fi/figurine/package.nix
 delete mode 100644 pkgs/tools/misc/figurine/default.nix

diff --git a/pkgs/by-name/fi/figurine/package.nix b/pkgs/by-name/fi/figurine/package.nix
new file mode 100644
index 000000000000..06b23c7b664b
--- /dev/null
+++ b/pkgs/by-name/fi/figurine/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+let
+  version = "1.3.0";
+in
+buildGoModule rec {
+  pname = "figurine";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "arsham";
+    repo = "figurine";
+    rev = "v${version}";
+    hash = "sha256-1q6Y7oEntd823nWosMcKXi6c3iWsBTxPnSH4tR6+XYs=";
+  };
+
+  vendorHash = "sha256-mLdAaYkQH2RHcZft27rDW1AoFCWKiUZhh2F0DpqZELw=";
+
+  ldflags = [
+      "-s"
+      "-w"
+      "-X main.version=${version}"
+      "-X main.currentSha=${src.rev}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/arsham/figurine";
+    description = "Print your name in style";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ironicbadger ];
+  };
+}
diff --git a/pkgs/tools/misc/figurine/default.nix b/pkgs/tools/misc/figurine/default.nix
deleted file mode 100644
index e26bb6617234..000000000000
--- a/pkgs/tools/misc/figurine/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, buildGoModule
-}:
-
-let
-  version = "1.3.0";
-in
-buildGoModule {
-  pname = "figurine";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "arsham";
-    repo = "figurine";
-    rev = "v${version}";
-    hash = "sha256-1q6Y7oEntd823nWosMcKXi6c3iWsBTxPnSH4tR6+XYs=";
-  };
-
-  vendorSha256 = "sha256-mLdAaYkQH2RHcZft27rDW1AoFCWKiUZhh2F0DpqZELw=";
-
-  meta = with lib; {
-    homepage = "https://github.com/arsham/figurine";
-    description = "Print your name in style";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ironicbadger ];
-  };
-}
