From: "WhenFreedom" <97380298+WhenFreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add swhkd to nixpkgs
Date: Thu, 28 Mar 2024 04:00:02 +0000
Message-ID: <299648.patch.e2b5492eaffd@nixpkgs.nixlore.dev>
In-Reply-To: <299648@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648/commits/e2b5492eaffd2c17c821b837b42086395f80cece
X-GitHub-Login: WhenFreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swhkd/default.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sw/swhkd/default.nix

diff --git a/pkgs/by-name/sw/swhkd/default.nix b/pkgs/by-name/sw/swhkd/default.nix
new file mode 100644
index 000000000000..4ad479134e47
--- /dev/null
+++ b/pkgs/by-name/sw/swhkd/default.nix
@@ -0,0 +1,36 @@
+{lib, rustPlatform, fetchFromGitHub, pkg-config, pkgs }:
+
+  rustPlatform.buildRustPackage rec {
+    pname = "swhkd";
+    version = "1.2.1";
+
+    src = fetchFromGitHub {
+        owner = "waycrate";
+        repo = "swhkd";
+        rev = "refs/tags/${version}";
+        hash = "sha256-VQW01j2RxhLUx59LAopZEdA7TyZBsJrF1Ym3LumvFqA=";
+      };
+
+    nativeBuildInputs = with pkgs; [
+      pkg-config
+    ];
+
+    cargoHash = "sha256-NAVqwYJA0+X0dFC3PBaW+QJxvJtSgl4Y/VNfNO3jnLA=";
+
+    preBuild = ''
+      cargo generate-lockfile
+    '';
+
+    buildInputs = with pkgs; [
+      systemd
+      gcc.cc.libgcc
+    ];
+
+    meta = with lib; {
+        description = "Wayland fork of sxhkd";
+        homepage = "https://github.com/waycrate/swhkd";
+        license = licenses.bsd2;
+        maintainers = with maintainers; [ WhenFreedom ];
+        mainProgram = "swhkd";
+      };
+  }
