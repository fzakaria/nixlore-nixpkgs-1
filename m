From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] git-workspace: move to pkgs/by-name
Date: Mon, 03 Mar 2025 09:18:15 +0000
Message-ID: <386652.patch.939cc36255bf@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/939cc36255bf3bb84993b315f03c4114cc11abbd
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3eeb3fed000d9307da3677c97adaf2686430427d)
---
 .../git-workspace/default.nix                 | 41 -------------------
 pkgs/by-name/gi/git-workspace/package.nix     | 35 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 35 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-workspace/default.nix
 create mode 100644 pkgs/by-name/gi/git-workspace/package.nix

diff --git a/pkgs/applications/version-management/git-workspace/default.nix b/pkgs/applications/version-management/git-workspace/default.nix
deleted file mode 100644
index 36ca542517f9..000000000000
--- a/pkgs/applications/version-management/git-workspace/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, libiconv
-, Security
-, pkg-config
-, openssl
-, nix-update-script
-, testers
-, git-workspace
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "git-workspace";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "orf";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-sS452PCX2G49Q5tnScG+ySkUAhFctGsGZrMvQXL7WkY=";
-  };
-
-  cargoHash = "sha256-OrAZ4SGhqP+cGYB2gUIh6rON67hBRmgnq1nn9cEUAU0=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv Security ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Sync personal and work git repositories from multiple providers";
-    homepage = "https://github.com/orf/git-workspace";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ misuzu ];
-    mainProgram = "git-workspace";
-  };
-}
diff --git a/pkgs/by-name/gi/git-workspace/package.nix b/pkgs/by-name/gi/git-workspace/package.nix
new file mode 100644
index 000000000000..402cc4c7671e
--- /dev/null
+++ b/pkgs/by-name/gi/git-workspace/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, openssl
+, nix-update-script
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "git-workspace";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "orf";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-sS452PCX2G49Q5tnScG+ySkUAhFctGsGZrMvQXL7WkY=";
+  };
+
+  cargoHash = "sha256-OrAZ4SGhqP+cGYB2gUIh6rON67hBRmgnq1nn9cEUAU0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Sync personal and work git repositories from multiple providers";
+    homepage = "https://github.com/orf/git-workspace";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ misuzu ];
+    mainProgram = "git-workspace";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aafcc645393a..cd5900c51033 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1295,10 +1295,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  git-workspace = callPackage ../applications/version-management/git-workspace {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   gitlint = python3Packages.callPackage ../applications/version-management/gitlint { };
 
   gitmux = callPackage ../applications/version-management/gitmux { buildGoModule = buildGo122Module; };
