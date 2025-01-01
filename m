From: "Adriano Caloiaro" <code@adriano.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] di-tui: init at 1.11.1
Date: Wed, 01 Jan 2025 16:56:04 +0000
Message-ID: <370001.patch.48d96f4be3f3@nixpkgs.nixlore.dev>
In-Reply-To: <370001@nixpkgs.nixlore.dev>
References: <370001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370001/commits/48d96f4be3f39712e0f416d0eb5e5a3794a5cacd
X-GitHub-Login: acaloiaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/di-tui/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/di/di-tui/package.nix

diff --git a/pkgs/by-name/di/di-tui/package.nix b/pkgs/by-name/di/di-tui/package.nix
new file mode 100644
index 000000000000..439237d27497
--- /dev/null
+++ b/pkgs/by-name/di/di-tui/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  nix-update-script,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "di-tui";
+  version = "1.11.1";
+
+  src = fetchFromGitHub {
+    owner = "acaloiaro";
+    repo = "di-tui";
+    rev = "v${version}";
+    hash = "sha256-jX+2wdnkJPEtCWoMNbwgn3c+LsEktYa5lIfSXY0Wsew=";
+  };
+
+  vendorHash = "sha256-b7dG0nSjPQpjWUbOlIxWudPZWKqtq96sQaJxKvsQT9I=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A simple terminal UI player for di.fm";
+    homepage = "https://github.com/acaloiaro/di-tui";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.acaloiaro ];
+    mainProgram = "di-tui";
+  };
+}
