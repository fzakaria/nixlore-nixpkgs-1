From: "Alexy Mantha" <alexy@mantha.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tygo: init at 0.2.17
Date: Mon, 28 Oct 2024 03:04:56 +0000
Message-ID: <351800.patch.4dbe44a147dd@nixpkgs.nixlore.dev>
In-Reply-To: <351800@nixpkgs.nixlore.dev>
References: <351800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351800/commits/4dbe44a147dd323dc0aa3f5b6a44af03c410733b
X-GitHub-Login: alexymantha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexy Mantha <alexy@mantha.dev>
---
 pkgs/by-name/ty/tygo/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ty/tygo/package.nix

diff --git a/pkgs/by-name/ty/tygo/package.nix b/pkgs/by-name/ty/tygo/package.nix
new file mode 100644
index 000000000000..10a8ae2c9333
--- /dev/null
+++ b/pkgs/by-name/ty/tygo/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "tygo";
+  version = "0.2.17";
+
+  src = fetchFromGitHub {
+    owner = "gzuidhof";
+    repo = "tygo";
+    rev = "v${version}";
+    hash = "sha256-yaXS+DS/xeIQXhn3L6x2lp/xu4OxrBqr5wKVbADhZkU=";
+  };
+
+  vendorHash = "sha256-E73yqGhPzZA/1xTYGvTBy0/b4SE9hzx+gdhjX3ClE/Y=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-extldflags -static"
+  ];
+
+  meta = {
+    description = "Generate Typescript types from Golang source code";
+    homepage = "https://github.com/gzuidhof/tygo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexymantha ];
+    mainProgram = "tygo";
+  };
+}
