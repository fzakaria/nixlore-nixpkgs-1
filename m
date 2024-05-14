From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harmonia: migrate to by-name
Date: Tue, 14 May 2024 11:29:32 +0000
Message-ID: <311634.patch.f789a362e0cf@nixpkgs.nixlore.dev>
In-Reply-To: <311634@nixpkgs.nixlore.dev>
References: <311634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311634/commits/f789a362e0cfff7f9190cd176c5e65d976ec6ed7
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmonia/package.nix          | 50 +++++++++++++++++++
 .../package-management/harmonia/default.nix   | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ha/harmonia/package.nix
 delete mode 100644 pkgs/tools/package-management/harmonia/default.nix

diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
new file mode 100644
index 000000000000..8e174cf68a89
--- /dev/null
+++ b/pkgs/by-name/ha/harmonia/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, boost
+, fetchFromGitHub
+, libsodium
+, nixVersions
+, pkg-config
+, rustPlatform
+, stdenv
+, nix-update-script
+, nixosTests
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "harmonia";
+  version = "0.7.5";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = pname;
+    rev = "refs/tags/${pname}-v${version}";
+    hash = "sha256-QqRq5maYk4hDl0MXkj9wOPWUta5b+kXG9e/kqRorNE4=";
+  };
+
+  cargoHash = "sha256-dlmSn4cWU6RqEiUoQYNJFhxu3owplkxlbtszBxm+GbU=";
+
+  nativeBuildInputs = [
+    pkg-config nixVersions.nix_2_21
+  ];
+
+  buildInputs = [
+    boost
+    libsodium
+    nixVersions.nix_2_21
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex" "harmonia-v(.*)" ];
+    };
+    tests = { inherit (nixosTests) harmonia; };
+  };
+
+  meta = with lib; {
+    description = "Nix binary cache";
+    homepage = "https://github.com/nix-community/harmonia";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mic92 ];
+    mainProgram = "harmonia";
+  };
+}
diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
deleted file mode 100644
index 8e174cf68a89..000000000000
--- a/pkgs/tools/package-management/harmonia/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, boost
-, fetchFromGitHub
-, libsodium
-, nixVersions
-, pkg-config
-, rustPlatform
-, stdenv
-, nix-update-script
-, nixosTests
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "harmonia";
-  version = "0.7.5";
-
-  src = fetchFromGitHub {
-    owner = "nix-community";
-    repo = pname;
-    rev = "refs/tags/${pname}-v${version}";
-    hash = "sha256-QqRq5maYk4hDl0MXkj9wOPWUta5b+kXG9e/kqRorNE4=";
-  };
-
-  cargoHash = "sha256-dlmSn4cWU6RqEiUoQYNJFhxu3owplkxlbtszBxm+GbU=";
-
-  nativeBuildInputs = [
-    pkg-config nixVersions.nix_2_21
-  ];
-
-  buildInputs = [
-    boost
-    libsodium
-    nixVersions.nix_2_21
-  ];
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [ "--version-regex" "harmonia-v(.*)" ];
-    };
-    tests = { inherit (nixosTests) harmonia; };
-  };
-
-  meta = with lib; {
-    description = "Nix binary cache";
-    homepage = "https://github.com/nix-community/harmonia";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mic92 ];
-    mainProgram = "harmonia";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70c7e48a82bb..dc586c5deca0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8901,8 +8901,6 @@ with pkgs;
 
   hardinfo = callPackage ../tools/system/hardinfo { };
 
-  harmonia = callPackage ../tools/package-management/harmonia { };
-
   hayagriva = callPackage ../tools/typesetting/hayagriva { };
 
   hcl2json = callPackage ../applications/misc/hcl2json { };
