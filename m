From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliqr: init at 0.1.25
Date: Thu, 24 Oct 2024 04:31:42 +0000
Message-ID: <350841.patch.8a19882bd9fd@nixpkgs.nixlore.dev>
In-Reply-To: <350841@nixpkgs.nixlore.dev>
References: <350841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350841/commits/8a19882bd9fdf448d02a58e4ba017a89cd5fae37
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliqr/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cl/cliqr/package.nix

diff --git a/pkgs/by-name/cl/cliqr/package.nix b/pkgs/by-name/cl/cliqr/package.nix
new file mode 100644
index 000000000000..5f2ad0596f3f
--- /dev/null
+++ b/pkgs/by-name/cl/cliqr/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cliqr";
+  version = "0.1.25";
+
+  src = fetchFromGitHub {
+    owner = "paepckehh";
+    repo = "cliqr";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-iPNI92kCNFXRiV5NV7Yj0gznwNeFoW02yh6QLrkBYO0=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    changelog = "https://github.com/paepckehh/cliqr/releases/tag/v${version}";
+    homepage = "https://paepcke.de/cliqr";
+    description = "Transfer, share data & secrets via console qr codes";
+    license = lib.licenses.bsd3;
+    mainProgram = "cliqr";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+}
