From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hebbot: move from `matrix-hebbot`
Date: Wed, 30 Oct 2024 13:52:38 +0000
Message-ID: <352379.patch.b0f5d7c1f54b@nixpkgs.nixlore.dev>
In-Reply-To: <352379@nixpkgs.nixlore.dev>
References: <352379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352379/commits/b0f5d7c1f54b6959e7f5a8a443f71a4463ccf553
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attribute move was sadly overlooked by the migration to
`pkgs/by-name`, it has not been in a stable release so far.
---
 pkgs/by-name/he/hebbot/package.nix        | 67 +++++++++++++++++++++++
 pkgs/by-name/ma/matrix-hebbot/package.nix | 67 -----------------------
 2 files changed, 67 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/he/hebbot/package.nix
 delete mode 100644 pkgs/by-name/ma/matrix-hebbot/package.nix

diff --git a/pkgs/by-name/he/hebbot/package.nix b/pkgs/by-name/he/hebbot/package.nix
new file mode 100644
index 000000000000..76517fdf22c0
--- /dev/null
+++ b/pkgs/by-name/he/hebbot/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  rustPlatform,
+  pkg-config,
+  cmake,
+  openssl,
+  autoconf,
+  automake,
+  darwin,
+  unstableGitUpdater,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hebbot";
+  version = "2.1-unstable-2024-09-20";
+
+  src = fetchFromGitHub {
+    owner = "haecker-felix";
+    repo = "hebbot";
+    rev = "4c7152a3ce88ecfbac06f823abd4fd849e0c30d1";
+    hash = "sha256-y+KpxiEzVAggFoPvTOy0IEmAo2V6mOpM0VzEScUOtsM=";
+  };
+
+  cargoHash = "sha256-7AEWQIUHpeK4aNFzzU10YeJErD0fJ6yQSHwFe4utOFo=";
+
+  nativeBuildInputs =
+    [
+      pkg-config
+      cmake
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      autoconf
+      automake
+    ];
+
+  buildInputs =
+    [
+      openssl
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  NIX_CFLAGS_LINK = [
+    "-L${lib.getLib openssl}/lib"
+    "-L${lib.getLib sqlite}/lib"
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Matrix bot which can generate \"This Week in X\" like blog posts ";
+    homepage = "https://github.com/haecker-felix/hebbot";
+    changelog = "https://github.com/haecker-felix/hebbot/releases/tag/v${version}";
+    license = with lib.licenses; [ agpl3Only ];
+    mainProgram = "hebbot";
+    maintainers = with lib.maintainers; [ a-kenji ];
+  };
+}
diff --git a/pkgs/by-name/ma/matrix-hebbot/package.nix b/pkgs/by-name/ma/matrix-hebbot/package.nix
deleted file mode 100644
index 76517fdf22c0..000000000000
--- a/pkgs/by-name/ma/matrix-hebbot/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  rustPlatform,
-  pkg-config,
-  cmake,
-  openssl,
-  autoconf,
-  automake,
-  darwin,
-  unstableGitUpdater,
-  sqlite,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hebbot";
-  version = "2.1-unstable-2024-09-20";
-
-  src = fetchFromGitHub {
-    owner = "haecker-felix";
-    repo = "hebbot";
-    rev = "4c7152a3ce88ecfbac06f823abd4fd849e0c30d1";
-    hash = "sha256-y+KpxiEzVAggFoPvTOy0IEmAo2V6mOpM0VzEScUOtsM=";
-  };
-
-  cargoHash = "sha256-7AEWQIUHpeK4aNFzzU10YeJErD0fJ6yQSHwFe4utOFo=";
-
-  nativeBuildInputs =
-    [
-      pkg-config
-      cmake
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      autoconf
-      automake
-    ];
-
-  buildInputs =
-    [
-      openssl
-    ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.Security
-      darwin.apple_sdk.frameworks.SystemConfiguration
-    ];
-
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-  };
-
-  NIX_CFLAGS_LINK = [
-    "-L${lib.getLib openssl}/lib"
-    "-L${lib.getLib sqlite}/lib"
-  ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Matrix bot which can generate \"This Week in X\" like blog posts ";
-    homepage = "https://github.com/haecker-felix/hebbot";
-    changelog = "https://github.com/haecker-felix/hebbot/releases/tag/v${version}";
-    license = with lib.licenses; [ agpl3Only ];
-    mainProgram = "hebbot";
-    maintainers = with lib.maintainers; [ a-kenji ];
-  };
-}
