From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stayrtr: refactor and convert to by-name
Date: Sun, 13 Oct 2024 15:36:21 +0000
Message-ID: <348291.patch.24f4b6e07fdd@nixpkgs.nixlore.dev>
In-Reply-To: <348291@nixpkgs.nixlore.dev>
References: <348291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348291/commits/24f4b6e07fdd089dda5ac9ab185cfe88d87fe746
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stayrtr/package.nix | 38 +++++++++++++++++++++++++++++
 pkgs/servers/stayrtr/default.nix    | 36 ---------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/st/stayrtr/package.nix
 delete mode 100644 pkgs/servers/stayrtr/default.nix

diff --git a/pkgs/by-name/st/stayrtr/package.nix b/pkgs/by-name/st/stayrtr/package.nix
new file mode 100644
index 000000000000..6ba2edd8feb6
--- /dev/null
+++ b/pkgs/by-name/st/stayrtr/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, stayrtr
+, testers
+}:
+
+buildGoModule rec {
+  pname = "stayrtr";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "bgp";
+    repo = "stayrtr";
+    rev = "v${version}";
+    hash = "sha256-uNZe3g8hs9c0uXrkWSTA+e/gziOpWqx5oFIJ2ZPgEzU=";
+  };
+  vendorHash = "sha256-0PtQzwBhUoASUMnAAVZ4EIDmqIEaH0nct2ngyIkR+Qg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = stayrtr;
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/bgp/stayrtr/releases/tag/v${version}";
+    description = "RPKI-To-Router server implementation in Go";
+    homepage = "https://github.com/bgp/stayrtr/";
+    license = licenses.bsd3;
+    mainProgram = "stayrtr";
+    maintainers = with maintainers; [ _0x4A6F ];
+  };
+}
diff --git a/pkgs/servers/stayrtr/default.nix b/pkgs/servers/stayrtr/default.nix
deleted file mode 100644
index 7ddb1a88d067..000000000000
--- a/pkgs/servers/stayrtr/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-, stayrtr
-, testers
-}:
-
-buildGoModule rec {
-  pname = "stayrtr";
-  version = "0.6.1";
-
-  src = fetchFromGitHub {
-    owner = "bgp";
-    repo = "stayrtr";
-    rev = "v${version}";
-    hash = "sha256-uNZe3g8hs9c0uXrkWSTA+e/gziOpWqx5oFIJ2ZPgEzU=";
-  };
-  vendorHash = "sha256-0PtQzwBhUoASUMnAAVZ4EIDmqIEaH0nct2ngyIkR+Qg=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  passthru.tests.version = testers.testVersion {
-    package = stayrtr;
-  };
-
-  meta = with lib; {
-    description = "Simple RPKI-To-Router server. (Hard fork of GoRTR)";
-    homepage = "https://github.com/bgp/stayrtr/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ _0x4A6F ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78e7bf05bef0..e3167b40c587 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38234,8 +38234,6 @@ with pkgs;
 
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
-  stayrtr = callPackage ../servers/stayrtr { };
-
   sunshine = callPackage ../servers/sunshine { };
 
   sentencepiece = callPackage ../development/libraries/sentencepiece { };
