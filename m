From: "Dilip" <igoldlip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgv: init at 0.0.1
Date: Mon, 07 Apr 2025 04:49:32 +0000
Message-ID: <396728.patch.d7c789aa1836@nixpkgs.nixlore.dev>
In-Reply-To: <396728@nixpkgs.nixlore.dev>
References: <396728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396728/commits/d7c789aa18368a239f9ddc172448d35e4cc0307d
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgv/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/tg/tgv/package.nix

diff --git a/pkgs/by-name/tg/tgv/package.nix b/pkgs/by-name/tg/tgv/package.nix
new file mode 100644
index 000000000000..c26ffee587b0
--- /dev/null
+++ b/pkgs/by-name/tg/tgv/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tgv";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "zeqianli";
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
+    hash = "sha256-/oMnuSzFzJhYaNwVHI2qyNSBYB/3bRjBHS7dq6QLCs8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    openssl
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-4yF5xaqMF9wMFRtTw33KjTH9V4rU7eCXT+HVtSBl7hE=";
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Explore genomes in the terminal.";
+    homepage = "https://github.com/zeqianli/tgv";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.idlip ];
+  };
+})
