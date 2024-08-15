From: "Severin Lochschmidt" <seviron53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csv-tui: init at 1.1
Date: Thu, 15 Aug 2024 12:02:42 +0000
Message-ID: <334839.patch.f55abc85a92d@nixpkgs.nixlore.dev>
In-Reply-To: <334839@nixpkgs.nixlore.dev>
References: <334839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334839/commits/f55abc85a92dfa8ad7a68011a6f248f76fca02d2
X-GitHub-Login: ottoblep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csv-tui/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/cs/csv-tui/package.nix

diff --git a/pkgs/by-name/cs/csv-tui/package.nix b/pkgs/by-name/cs/csv-tui/package.nix
new file mode 100644
index 000000000000..cab49e4ddaa7
--- /dev/null
+++ b/pkgs/by-name/cs/csv-tui/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "csv-tui";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "nathangavin";
+    repo = "csv-tui";
+    rev = "v${version}";
+    hash = "sha256-IRXLwZ2FHcCDmDVJ0xnV/4q+X2AFXPX/+Ph4Xxo3DyM=";
+  };
+
+  cargoHash = "sha256-wgeVcX0zSXffAuvKw2eKXC846WlC8F9UGMoxP3IXoLE=";
+
+  meta = {
+    description = "Terminal based csv editor which is designed to be memory efficient but still useful";
+    homepage = "https://github.com/nathangavin/csv-tui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ottoblep ];
+    mainProgram = "csv_tui";
+  };
+}
