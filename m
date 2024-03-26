From: "Janez Troha" <239513+dz0ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add Ogen package
Date: Tue, 26 Mar 2024 11:54:12 +0000
Message-ID: <299164.patch.d3c5f75e5a56@nixpkgs.nixlore.dev>
In-Reply-To: <299164@nixpkgs.nixlore.dev>
References: <299164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299164/commits/d3c5f75e5a569eab497edcbd9fe50ac1ba85641a
X-GitHub-Login: dz0ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ogen/default.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/tools/networking/ogen/default.nix

diff --git a/pkgs/tools/networking/ogen/default.nix b/pkgs/tools/networking/ogen/default.nix
new file mode 100644
index 000000000000..8d203a5ca881
--- /dev/null
+++ b/pkgs/tools/networking/ogen/default.nix
@@ -0,0 +1,25 @@
+{
+  pkgs,
+  lib,
+}:
+pkgs.buildGoModule rec {
+  pname = "ogen";
+  version = "1.0.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "ogen-go";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-wIcxICfBY5YHVqKHtHd2wzcaDmkzgp7eD6zEvnsRaIU=";
+  };
+
+  vendorHash = "sha256-EL8FcAnDMekHBIDRdGqQO4JNESjGC7MQ5aUcDkRqrbg=";
+  doCheck = false;
+
+  subPackages = ["cmd/ogen"];
+
+  meta = with lib; {
+    description = "OpenAPI v3 code generator for go";
+    homepage = "https://github.com/ogen-go/ogen";
+  };
+}
