From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] linuxwave: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:05 +0000
Message-ID: <307268.patch.7c29ec7c6a2b@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/7c29ec7c6a2b9f1c5a80761280b9a6129d26aa6b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxwave/package.nix  | 38 ++++++++++++++++++++++++++
 pkgs/tools/audio/linuxwave/default.nix | 38 --------------------------
 pkgs/top-level/all-packages.nix        |  2 +-
 3 files changed, 39 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/li/linuxwave/package.nix
 delete mode 100644 pkgs/tools/audio/linuxwave/default.nix

diff --git a/pkgs/by-name/li/linuxwave/package.nix b/pkgs/by-name/li/linuxwave/package.nix
new file mode 100644
index 000000000000..a86297347b23
--- /dev/null
+++ b/pkgs/by-name/li/linuxwave/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, installShellFiles
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linuxwave";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "orhun";
+    repo = "linuxwave";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-5c8h9bAe3Qv7PJ3PPcwMJYKPlWsmnqshe6vLIgtdDiQ=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    zig.hook
+  ];
+
+  postInstall = ''
+    installManPage man/linuxwave.1
+  '';
+
+  meta = {
+    homepage = "https://github.com/orhun/linuxwave";
+    description = "Generate music from the entropy of Linux";
+    changelog = "https://github.com/orhun/linuxwave/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ figsoda ];
+    inherit (zig.meta) platforms;
+    mainProgram = "linuxwave";
+  };
+})
diff --git a/pkgs/tools/audio/linuxwave/default.nix b/pkgs/tools/audio/linuxwave/default.nix
deleted file mode 100644
index a86297347b23..000000000000
--- a/pkgs/tools/audio/linuxwave/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, installShellFiles
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "linuxwave";
-  version = "0.1.5";
-
-  src = fetchFromGitHub {
-    owner = "orhun";
-    repo = "linuxwave";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-5c8h9bAe3Qv7PJ3PPcwMJYKPlWsmnqshe6vLIgtdDiQ=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    zig.hook
-  ];
-
-  postInstall = ''
-    installManPage man/linuxwave.1
-  '';
-
-  meta = {
-    homepage = "https://github.com/orhun/linuxwave";
-    description = "Generate music from the entropy of Linux";
-    changelog = "https://github.com/orhun/linuxwave/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ figsoda ];
-    inherit (zig.meta) platforms;
-    mainProgram = "linuxwave";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abb409ae7520..5981174b730d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9764,7 +9764,7 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  linuxwave = callPackage ../tools/audio/linuxwave {
+  linuxwave = callPackage ../by-name/li/linuxwave/package.nix {
     zig = zig_0_10;
   };
 
