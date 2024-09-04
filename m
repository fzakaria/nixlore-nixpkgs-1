From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gex: move to by-name && run nixfmt
Date: Wed, 04 Sep 2024 13:11:17 +0000
Message-ID: <339540.patch.f55336103cb7@nixpkgs.nixlore.dev>
In-Reply-To: <339540@nixpkgs.nixlore.dev>
References: <339540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339540/commits/f55336103cb79a4e1aab29fe9f0ba351e69106d9
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gex/default.nix        | 42 ---------------
 pkgs/by-name/ge/gex/package.nix               | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 52 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gex/default.nix
 create mode 100644 pkgs/by-name/ge/gex/package.nix

diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
deleted file mode 100644
index 51a8839261af..000000000000
--- a/pkgs/applications/version-management/gex/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, libgit2
-, Security
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gex";
-  version = "0.6.4";
-
-  src = fetchFromGitHub {
-    owner = "Piturnah";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Xer7a3UtFIv3idchI7DfZ5u6qgDW/XFWi5ihtcREXqo=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libgit2
-  ] ++ lib.optionals stdenv.isDarwin [
-    Security
-  ];
-
-  # force the libgit2-sys crate to use the system libgit2 library
-  LIBGIT2_NO_VENDOR = 1;
-
-  cargoHash = "sha256-HNz1wwn0eUhNR6ZLLPMse8LmAS4CzADx0ZR9gJgJQCg=";
-
-  meta = with lib; {
-    description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
-    homepage = "https://github.com/Piturnah/gex";
-    changelog = "https://github.com/Piturnah/gex/releases/tag/${src.rev}";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ azd325 evanrichter piturnah ];
-    mainProgram = "gex";
-  };
-}
diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
new file mode 100644
index 000000000000..50336ec56021
--- /dev/null
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gex";
+  version = "0.6.4";
+
+  src = fetchFromGitHub {
+    owner = "Piturnah";
+    repo = "gex";
+    rev = "v${version}";
+    hash = "sha256-Xer7a3UtFIv3idchI7DfZ5u6qgDW/XFWi5ihtcREXqo=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [
+      libgit2
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  # force the libgit2-sys crate to use the system libgit2 library
+  LIBGIT2_NO_VENDOR = 1;
+
+  cargoHash = "sha256-HNz1wwn0eUhNR6ZLLPMse8LmAS4CzADx0ZR9gJgJQCg=";
+
+  meta = with lib; {
+    description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
+    homepage = "https://github.com/Piturnah/gex";
+    changelog = "https://github.com/Piturnah/gex/releases/tag/${src.rev}";
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with maintainers; [
+      azd325
+      evanrichter
+      piturnah
+    ];
+    mainProgram = "gex";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7deff9c7b8c4..dd43f95f75b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2161,10 +2161,6 @@ with pkgs;
 
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
-  gex = callPackage ../applications/version-management/gex {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   gfold = callPackage ../applications/version-management/gfold {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
