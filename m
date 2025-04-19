From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just-lsp: init at 0.2.0
Date: Sat, 19 Apr 2025 21:46:41 +0000
Message-ID: <400185.patch.dc87faa0b2ed@nixpkgs.nixlore.dev>
In-Reply-To: <400185@nixpkgs.nixlore.dev>
References: <400185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400185/commits/dc87faa0b2ed7c846b2be0f441a5c973c279b2e3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/just-lsp/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ju/just-lsp/package.nix

diff --git a/pkgs/by-name/ju/just-lsp/package.nix b/pkgs/by-name/ju/just-lsp/package.nix
new file mode 100644
index 000000000000..d41b255d3b6a
--- /dev/null
+++ b/pkgs/by-name/ju/just-lsp/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "just-lsp";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "terror";
+    repo = "just-lsp";
+    tag = finalAttrs.version;
+    hash = "sha256-c/fdj4lEmID4u97fGPXnPLULS7Rxe6P8icmsfjGjT+w=";
+  };
+
+  cargoHash = "sha256-qPMtYaCvSAnLXrLX20QKbgXo9L1HYxJW4uZIzXhpD/A=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Language server for just";
+    homepage = "https://github.com/terror/just-lsp";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "just-lsp";
+  };
+})
