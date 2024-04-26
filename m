From: "locorock" <brognoli.davide.97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix issue with package.nix 3
Date: Fri, 26 Apr 2024 15:26:54 +0000
Message-ID: <307005.patch.cd30e8b8a9c6@nixpkgs.nixlore.dev>
In-Reply-To: <307005@nixpkgs.nixlore.dev>
References: <307005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307005/commits/cd30e8b8a9c68353a8f1b669c3a6cede5671664e
X-GitHub-Login: Locorock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drafting/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/by-name/dr/drafting/package.nix | 28 ----------------------------
 2 files changed, 28 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/dr/drafting/default.nix
 delete mode 100644 pkgs/by-name/dr/drafting/package.nix

diff --git a/pkgs/by-name/dr/drafting/default.nix b/pkgs/by-name/dr/drafting/default.nix
new file mode 100644
index 000000000000..89bd699e395e
--- /dev/null
+++ b/pkgs/by-name/dr/drafting/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "drafting";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "indestructible-type";
+    repo = "Drafting";
+    rev = "14182b3381808ecb310dbe83673ae86a7e4e0e2d";
+    hash = "sha256-Ejo4getOk8gx6fxhZlvh4AAJrJtWJH0UyEpG+a+26wI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 fonts/otf/*.otf -t $out/share/fonts/opentype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/indestructible-type/Drafting";
+    description = "A monospace font by Indestructible Type";
+    license = licenses.ofl;
+    maintainers = [ maintainers.locorock ];
+  };
+}
diff --git a/pkgs/by-name/dr/drafting/package.nix b/pkgs/by-name/dr/drafting/package.nix
deleted file mode 100644
index 89bd699e395e..000000000000
--- a/pkgs/by-name/dr/drafting/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenvNoCC, fetchFromGitHub }:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "drafting";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "indestructible-type";
-    repo = "Drafting";
-    rev = "14182b3381808ecb310dbe83673ae86a7e4e0e2d";
-    hash = "sha256-Ejo4getOk8gx6fxhZlvh4AAJrJtWJH0UyEpG+a+26wI=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 fonts/otf/*.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/indestructible-type/Drafting";
-    description = "A monospace font by Indestructible Type";
-    license = licenses.ofl;
-    maintainers = [ maintainers.locorock ];
-  };
-}
