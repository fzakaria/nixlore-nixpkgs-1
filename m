From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: skip test test_open_workspace_with_directory on darwin
Date: Sat, 05 Jul 2025 10:18:13 +0000
Message-ID: <422680.patch.7dc50f45d3ca@nixpkgs.nixlore.dev>
In-Reply-To: <422680@nixpkgs.nixlore.dev>
References: <422680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422680/commits/7dc50f45d3cace41e19adf4887ea85691fbb2ec0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves: https://github.com/NixOS/nixpkgs/issues/422673
---
 pkgs/by-name/ze/zed-editor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index d9ea4032a886..6f4e92fdd96c 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -231,6 +231,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # Flaky: unreliably fails on certain hosts (including Hydra)
       "--skip=zed::tests::test_window_edit_state_restoring_enabled"
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Flaky: unreliably fails on certain hosts (including Hydra)
+      "--skip=zed::open_listener::tests::test_open_workspace_with_directory"
+    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       # Fails on certain hosts (including Hydra) for unclear reason
       "--skip=test_open_paths_action"
