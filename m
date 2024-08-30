From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wush: init at 0.1.2
Date: Fri, 30 Aug 2024 11:07:04 +0000
Message-ID: <338382.patch.3643aa216202@nixpkgs.nixlore.dev>
In-Reply-To: <338382@nixpkgs.nixlore.dev>
References: <338382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338382/commits/3643aa2162025051d8c0ef77d771fe84b3bfee31
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wu/wush/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/wu/wush/package.nix

diff --git a/pkgs/by-name/wu/wush/package.nix b/pkgs/by-name/wu/wush/package.nix
new file mode 100644
index 000000000000..07d9ff880277
--- /dev/null
+++ b/pkgs/by-name/wu/wush/package.nix
@@ -0,0 +1,36 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+let
+  version = "0.1.2";
+in
+buildGoModule {
+  pname = "wush";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "coder";
+    repo = "wush";
+    rev = "v${version}";
+    hash = "sha256-r6LKEL9GxyiyQgM4AuLU/FcmYKOCg7EZDmAZQznCx8E=";
+  };
+
+  vendorHash = "sha256-e1XcoiJ55UoSNFUto6QM8HrQkkrBf8sv4L9J+7Lnu2I=";
+
+  ldflags = [
+    "-s -w -X main.version=${version}"
+  ];
+
+  CGO_ENABLED = 0;
+
+  meta = with lib; {
+    homepage = "https://github.com/coder/wush";
+    description = "Transfer files between computers via WireGuard";
+    changelog = "https://github.com/coder/wush/releases/tag/v${version}";
+    license = licenses.cc0;
+    mainProgram = "wush";
+    maintainers = with maintainers; [ abbe ];
+  };
+}
