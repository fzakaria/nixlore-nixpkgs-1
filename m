From: "Callum Leslie" <git@cleslie.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thrift-ls: init at 0.2.1
Date: Mon, 09 Sep 2024 12:47:43 +0000
Message-ID: <340767.patch.6162e8b74cba@nixpkgs.nixlore.dev>
In-Reply-To: <340767@nixpkgs.nixlore.dev>
References: <340767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340767/commits/6162e8b74cba9405472444ec7fce994ce367bb54
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift-ls/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/th/thrift-ls/package.nix

diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
new file mode 100644
index 000000000000..b41880c6a97d
--- /dev/null
+++ b/pkgs/by-name/th/thrift-ls/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "thrift-ls";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "joyme123";
+    repo = "thrift-ls";
+    rev = "v${version}";
+    hash = "sha256-ywrb1pOpqHnVhb9MA2cgkF5croA9iqtvLxvVmeloOpE=";
+  };
+
+  vendorHash = "sha256-YoZ2dku84065Ygh9XU6dOwmCkuwX0r8a0Oo8c1HPsS4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Thrift Language Server";
+    homepage = "https://github.com/joyme123/thrift-ls";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ callumio ];
+    mainProgram = "thrift-ls";
+  };
+}
