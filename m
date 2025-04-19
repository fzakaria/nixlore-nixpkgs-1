From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just-lsp: init at 0.2.0
Date: Sat, 19 Apr 2025 09:07:38 +0000
Message-ID: <400009.patch.6bb2e73ec98f@nixpkgs.nixlore.dev>
In-Reply-To: <400009@nixpkgs.nixlore.dev>
References: <400009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400009/commits/6bb2e73ec98f6b23a053fe00a0a08453f797b23d
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/just-lsp/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ju/just-lsp/package.nix

diff --git a/pkgs/by-name/ju/just-lsp/package.nix b/pkgs/by-name/ju/just-lsp/package.nix
new file mode 100644
index 000000000000..3cf163be374c
--- /dev/null
+++ b/pkgs/by-name/ju/just-lsp/package.nix
@@ -0,0 +1,25 @@
+{
+  fetchCrate,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "just-lsp";
+  version = "0.2.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-k8wb2A5f9LaE2mt/E+XugaWYuR9xFsWBhPw9guuYjbU=";
+  };
+
+  cargoHash = "sha256-qPMtYaCvSAnLXrLX20QKbgXo9L1HYxJW4uZIzXhpD/A=";
+
+  meta = {
+    homepage = "https://github.com/terror/just-lsp";
+    description = "language server for just";
+    license = lib.licenses.cc0;
+    mainProgram = "just-lsp";
+    maintainers = with lib.maintainers; [ vuimuich ];
+  };
+}
