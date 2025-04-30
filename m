From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-import-lint: init at 1.2.0
Date: Wed, 30 Apr 2025 10:43:55 +0000
Message-ID: <403019.patch.1116d49f9e70@nixpkgs.nixlore.dev>
In-Reply-To: <403019@nixpkgs.nixlore.dev>
References: <403019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403019/commits/1116d49f9e70c40bf2ad8b343cf8ae68061a76a2
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-import-lint/package.nix | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/go/go-import-lint/package.nix

diff --git a/pkgs/by-name/go/go-import-lint/package.nix b/pkgs/by-name/go/go-import-lint/package.nix
new file mode 100644
index 000000000000..37d2e6e4b7a0
--- /dev/null
+++ b/pkgs/by-name/go/go-import-lint/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "go-import-lint";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "hedhyw";
+    repo = "go-import-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YaIKtbdjqtmHGZgk3AlHrSJrWGMGJTIv1t/LYoB4vmw=";
+  };
+  vendorHash = null;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Golang source code analyzer that checks imports order";
+    homepage = "https://github.com/hedhyw/go-import-lint";
+    changelog = "https://github.com/hedhyw/go-import-lint/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "go-import-lint";
+  };
+})
