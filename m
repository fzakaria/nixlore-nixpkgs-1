From: "adamjhf" <git@freeth.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmx-lsp2: init at 0.1.4
Date: Fri, 21 Feb 2025 08:42:18 +0000
Message-ID: <383864.patch.cf906a75317b@nixpkgs.nixlore.dev>
In-Reply-To: <383864@nixpkgs.nixlore.dev>
References: <383864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383864/commits/cf906a75317b5ac92750119fe361170a193af321
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

review points
---
 pkgs/by-name/ht/htmx-lsp2/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ht/htmx-lsp2/package.nix

diff --git a/pkgs/by-name/ht/htmx-lsp2/package.nix b/pkgs/by-name/ht/htmx-lsp2/package.nix
new file mode 100644
index 000000000000..dd5ef8c5675d
--- /dev/null
+++ b/pkgs/by-name/ht/htmx-lsp2/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "htmx-lsp2";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "uros-5";
+    repo = "htmx-lsp2";
+    tag = "v${version}";
+    hash = "sha256-Okd4jPCZvVDWIXj7aRLRnrUOT0mD3rBr6VDEgoWXRZE=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-NDse9cgwnPDziVgPz7KBwoZcttypSB98EGoK4zN4tG4=";
+
+  meta = {
+    description = "Language server implementation for HTMX, a successor to htmx-lsp";
+    homepage = "https://github.com/uros-5/htmx-lsp2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ adamjhf ];
+    mainProgram = "htmx-lsp2";
+  };
+}
