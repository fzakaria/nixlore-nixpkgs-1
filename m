From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloud-whiteboard-server: init at 1.0.4
Date: Wed, 18 Sep 2024 11:22:20 +0000
Message-ID: <342773.patch.a79426217ad0@nixpkgs.nixlore.dev>
In-Reply-To: <342773@nixpkgs.nixlore.dev>
References: <342773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342773/commits/a79426217ad0739c62f7a88a5b8b4c8e55b8bfd7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nextcloud-whiteboard-server/package.nix   | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix

diff --git a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
new file mode 100644
index 000000000000..f8cf00516c22
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  stdenv,
+  makeWrapper,
+  nodejs,
+}:
+buildNpmPackage rec {
+  pname = "nextcloud-whiteboard-server";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "nextcloud";
+    repo = "whiteboard";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-27w8FZz9PbVdYV7yR5iRXi5edw7U/3bLVYfdRa8yPzo=";
+  };
+
+  npmDepsHash = "sha256-SwFQRDRo7Q8+0zYWx5szahJzDSoxkkJDPQ3qEdNLVaE=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    makeWrapper ${lib.getExe nodejs} "$out/bin/nextcloud-whiteboard-server" \
+      --add-flags "$out/lib/node_modules/whiteboard/websocket_server/main.js"
+  '';
+
+  meta = {
+    description = "Backend server for the Nextcloud Whiteboard app";
+    homepage = "https://apps.nextcloud.com/apps/whiteboard";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.onny ];
+  };
+}
