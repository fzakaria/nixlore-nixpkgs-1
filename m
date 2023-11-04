From: "pongo1231" <pongo1999712@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extest: init at 1.0.1
Date: Sat, 04 Nov 2023 20:12:19 +0000
Message-ID: <265515.patch.d5000301f570@nixpkgs.nixlore.dev>
In-Reply-To: <265515@nixpkgs.nixlore.dev>
References: <265515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265515/commits/d5000301f57086d7ec3003bbf8c754029cf66a0d
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extest/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ex/extest/package.nix

diff --git a/pkgs/by-name/ex/extest/package.nix b/pkgs/by-name/ex/extest/package.nix
new file mode 100644
index 000000000000..41cde818f406
--- /dev/null
+++ b/pkgs/by-name/ex/extest/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "extest";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "Supreeeme";
+    repo = pname;
+    rev = version;
+    hash = "sha256-N2QCTBZ2tDTq+rD40AcrLH3CG4fPBf7uiCKE25ob0Fc=";
+  };
+
+  cargoSha256 = "sha256-MSC0xZ1CnyFhiz8ETOGkbLzMDSMcgs5GeC8Igt0vvr0=";
+
+  meta = with lib; {
+    description = "X11 XTEST reimplementation primarily for Steam Controller on Wayland";
+    homepage = "https://github.com/Supreeeme/extest";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pongo1231 ];
+    platforms = platforms.linux;
+  };
+}
