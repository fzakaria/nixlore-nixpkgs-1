From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nil: migrate to by-name
Date: Tue, 06 Aug 2024 13:02:22 +0000
Message-ID: <332724.patch.23faf66c5631@nixpkgs.nixlore.dev>
In-Reply-To: <332724@nixpkgs.nixlore.dev>
References: <332724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332724/commits/23faf66c5631b73bbad57c465188f3ac5aa1dbc3
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nil/package.nix               | 37 +++++++++++++++++++
 .../tools/language-servers/nil/default.nix    | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/ni/nil/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/nil/default.nix

diff --git a/pkgs/by-name/ni/nil/package.nix b/pkgs/by-name/ni/nil/package.nix
new file mode 100644
index 000000000000..71ee69ac6199
--- /dev/null
+++ b/pkgs/by-name/ni/nil/package.nix
@@ -0,0 +1,37 @@
+{ lib, rustPlatform, fetchFromGitHub, nixVersions, nix-update-script }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nil";
+  version = "2024-08-06";
+
+  src = fetchFromGitHub {
+    owner = "oxalica";
+    repo = pname;
+    rev = version;
+    hash = "sha256-DqsN/VkYVr4M0PVRQKXPPOTaind5miYZURIYqM4MxYM=";
+  };
+
+  cargoHash = "sha256-E4wmVunaX5SeBlXaLEpzMZ+IY0YVeJ1NORPo9msHr6M=";
+
+  nativeBuildInputs = [
+    (lib.getBin nixVersions.latest)
+  ];
+
+  env.CFG_RELEASE = version;
+
+  # might be related to https://github.com/NixOS/nix/issues/5884
+  preBuild = ''
+    export NIX_STATE_DIR=$(mktemp -d)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Yet another language server for Nix";
+    homepage = "https://github.com/oxalica/nil";
+    changelog = "https://github.com/oxalica/nil/releases/tag/${version}";
+    license = with licenses; [ mit asl20 ];
+    maintainers = with maintainers; [ figsoda oxalica ];
+    mainProgram = "nil";
+  };
+}
diff --git a/pkgs/development/tools/language-servers/nil/default.nix b/pkgs/development/tools/language-servers/nil/default.nix
deleted file mode 100644
index 71ee69ac6199..000000000000
--- a/pkgs/development/tools/language-servers/nil/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, nixVersions, nix-update-script }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "nil";
-  version = "2024-08-06";
-
-  src = fetchFromGitHub {
-    owner = "oxalica";
-    repo = pname;
-    rev = version;
-    hash = "sha256-DqsN/VkYVr4M0PVRQKXPPOTaind5miYZURIYqM4MxYM=";
-  };
-
-  cargoHash = "sha256-E4wmVunaX5SeBlXaLEpzMZ+IY0YVeJ1NORPo9msHr6M=";
-
-  nativeBuildInputs = [
-    (lib.getBin nixVersions.latest)
-  ];
-
-  env.CFG_RELEASE = version;
-
-  # might be related to https://github.com/NixOS/nix/issues/5884
-  preBuild = ''
-    export NIX_STATE_DIR=$(mktemp -d)
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Yet another language server for Nix";
-    homepage = "https://github.com/oxalica/nil";
-    changelog = "https://github.com/oxalica/nil/releases/tag/${version}";
-    license = with licenses; [ mit asl20 ];
-    maintainers = with maintainers; [ figsoda oxalica ];
-    mainProgram = "nil";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9aea4bf5262..401e12c90c61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17413,8 +17413,6 @@ with pkgs;
 
   neocmakelsp = callPackage ../development/tools/language-servers/neocmakelsp { };
 
-  nil = callPackage ../development/tools/language-servers/nil { };
-
   inherit (callPackages ../development/tools/language-servers/nixd {
     llvmPackages = llvmPackages_16;
     nix = nixVersions.nix_2_19;
