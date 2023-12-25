From: "Ivan Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] swhkd: new package
Date: Mon, 25 Dec 2023 21:48:59 +0000
Message-ID: <276788.patch.30939d25eb52@nixpkgs.nixlore.dev>
In-Reply-To: <276788@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788/commits/30939d25eb528e00d626eae1dfab410f2097f828
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swhkd/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sw/swhkd/package.nix

diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
new file mode 100644
index 000000000000..2459b7c9239b
--- /dev/null
+++ b/pkgs/by-name/sw/swhkd/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, pkgs
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+}:
+let
+  name = "swhkd";
+  version = "30f25b5bf99df5f16d91b51a7bd397c1de075085";
+  buildInputs = with pkgs; [ systemd ];
+  nativeBuildInputs = with pkgs; [ pkg-config ];
+in
+rustPlatform.buildRustPackage rec {
+  inherit name buildInputs nativeBuildInputs;
+  src = fetchFromGitHub {
+    owner = "waycrate";
+    repo = name;
+    rev = version;
+    hash = "sha256-K05v2xw7G/ZJsf62g696TOSZHMAOWf24sT9JcvvBNx0=";
+  };
+  cargoHash = "sha256-E5AE18CfeX1HI/FbGDFoUDsPyG/CpJrD+8Ky7c+EQUw=";
+  meta = {
+    description = "Sxhkd clone for Wayland (works on TTY and X11 too)";
+    homepage = "https://github.com/waycrate/swhkd";
+    license = lib.licenses.bsd2;
+    mainProgram = "swhkd";
+  };
+}
