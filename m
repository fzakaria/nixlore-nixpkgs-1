From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst-live: move to `pkgs/by-name`
Date: Sat, 30 Mar 2024 09:37:40 +0000
Message-ID: <300200.patch.02910df6a561@nixpkgs.nixlore.dev>
In-Reply-To: <300200@nixpkgs.nixlore.dev>
References: <300200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300200/commits/02910df6a5616ae0694d7986385ad7e62313d839
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst-live/package.nix        | 41 +++++++++++++++++++
 pkgs/tools/typesetting/typst-live/default.nix | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ty/typst-live/package.nix
 delete mode 100644 pkgs/tools/typesetting/typst-live/default.nix

diff --git a/pkgs/by-name/ty/typst-live/package.nix b/pkgs/by-name/ty/typst-live/package.nix
new file mode 100644
index 000000000000..8968adbb5e1b
--- /dev/null
+++ b/pkgs/by-name/ty/typst-live/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, rustPlatform
+, fetchCrate
+, stdenv
+, darwin
+, makeWrapper
+, typst
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "typst-live";
+  version = "0.7.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-9GhrWhT0mYU2OOeoHGd5XY7BKO/S7cKTnURXi9dF+IU=";
+  };
+
+  cargoHash = "sha256-KGwmTXkY2nv5oWwjs5ZLz6u3bJ7YWJQPqOqJJNxKDkM=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/typst-live \
+      --suffix PATH : ${lib.makeBinPath [ typst ]}
+  '';
+
+  meta = with lib; {
+    description = "Hot reloading for your typst files";
+    homepage = "https://github.com/ItsEthra/typst-live";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "typst-live";
+  };
+}
diff --git a/pkgs/tools/typesetting/typst-live/default.nix b/pkgs/tools/typesetting/typst-live/default.nix
deleted file mode 100644
index 8968adbb5e1b..000000000000
--- a/pkgs/tools/typesetting/typst-live/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, rustPlatform
-, fetchCrate
-, stdenv
-, darwin
-, makeWrapper
-, typst
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "typst-live";
-  version = "0.7.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-9GhrWhT0mYU2OOeoHGd5XY7BKO/S7cKTnURXi9dF+IU=";
-  };
-
-  cargoHash = "sha256-KGwmTXkY2nv5oWwjs5ZLz6u3bJ7YWJQPqOqJJNxKDkM=";
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.CoreServices
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/typst-live \
-      --suffix PATH : ${lib.makeBinPath [ typst ]}
-  '';
-
-  meta = with lib; {
-    description = "Hot reloading for your typst files";
-    homepage = "https://github.com/ItsEthra/typst-live";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "typst-live";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 039950c8bc9e..d133beae8152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14104,8 +14104,6 @@ with pkgs;
 
   typos = callPackage ../development/tools/typos { };
 
-  typst-live = callPackage ../tools/typesetting/typst-live { };
-
   tz = callPackage ../tools/misc/tz { };
 
   u9fs = callPackage ../servers/u9fs { };
