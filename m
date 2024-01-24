From: "Danielle Lancashire" <dani@builds.terrible.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gow: init at unstable-2023-10-26
Date: Wed, 24 Jan 2024 18:02:01 +0000
Message-ID: <283553.patch.e9318a03a805@nixpkgs.nixlore.dev>
In-Reply-To: <283553@nixpkgs.nixlore.dev>
References: <283553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283553/commits/e9318a03a80505ab18eed73588e8e762dcc55e2e
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/go/gow/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/go/gow/package.nix

diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
new file mode 100644
index 000000000000..a4645d4c2ce8
--- /dev/null
+++ b/pkgs/by-name/go/gow/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "gow";
+  version = "unstable-2023-10-26";
+
+  src = fetchFromGitHub {
+    owner = "mitranim";
+    repo = "gow";
+    rev = "af11a6e1e9ebccdcdace2a6df619355b85494d74";
+    hash = "sha256-NmjJd3GVImCtYo5CxGnQHHPERx5R0sD4bzBsbxNGc3o=";
+  };
+
+  vendorHash = "sha256-Xw9V7bYaSfu5kA2505wmef2Ns/Y0RHKbZHUkvCtVNSM=";
+
+  meta = with lib; {
+    description = "Missing watch mode for Go commands. Watch Go files and execute a command like 'go run' or 'go test'";
+    homepage = "https://github.com/mitranim/gow";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ endocrimes ];
+    mainProgram = "gow";
+  };
+}
