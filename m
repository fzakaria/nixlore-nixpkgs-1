From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlpkg-cli: init at 0.2.3
Date: Thu, 25 Jul 2024 15:43:06 +0000
Message-ID: <329931.patch.69f52ac1e1b2@nixpkgs.nixlore.dev>
In-Reply-To: <329931@nixpkgs.nixlore.dev>
References: <329931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329931/commits/69f52ac1e1b257ee1f2efdabab8d87a36560c07d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlpkg-cli/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlpkg-cli/package.nix

diff --git a/pkgs/by-name/sq/sqlpkg-cli/package.nix b/pkgs/by-name/sq/sqlpkg-cli/package.nix
new file mode 100644
index 000000000000..0f58e490c45a
--- /dev/null
+++ b/pkgs/by-name/sq/sqlpkg-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "sqlpkg-cli";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "nalgeon";
+    repo = "sqlpkg-cli";
+    rev = "refs/tags/${version}";
+    hash = "sha256-qytqTaoslBcoIn84tSiLABwRcnY/FsyWYD3sugGEYB0=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    mv -v $out/bin/cli $out/bin/sqlpkg
+  '';
+
+  preCheck = ''
+    export HOME="$TMP"
+  '';
+
+  meta = {
+    description = "SQLite package manager";
+    homepage = "https://github.com/nalgeon/sqlpkg-cli";
+    changelog = "https://github.com/nalgeon/sqlpkg-cli/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pbsds ];
+    mainProgram = "sqlpkg";
+    platforms = lib.platforms.unix;
+    badPlatforms = [
+      "aarch64-linux" # assets_test.go:44: BuildAssetPath: unexpected error unsupported platform: linux-arm64
+      "x86_64-darwin" # assets_test.go:44: BuildAssetPath: unexpected error unsupported platform: darwin-amd64
+      "aach64-darwin" # install_test.go:22: installation error: failed to dequarantine files: exec: "xattr": executable file not found in $PATH
+    ];
+  };
+}
