From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcemapper: init at 0-unstable-2024-03-22
Date: Fri, 22 Nov 2024 06:05:27 +0000
Message-ID: <358070.patch.676035e961b6@nixpkgs.nixlore.dev>
In-Reply-To: <358070@nixpkgs.nixlore.dev>
References: <358070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358070/commits/676035e961b65c1e0162c32d8ab8eb4e0f935572
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcemapper/package.nix | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/so/sourcemapper/package.nix

diff --git a/pkgs/by-name/so/sourcemapper/package.nix b/pkgs/by-name/so/sourcemapper/package.nix
new file mode 100644
index 000000000000..98d6ae4c13e7
--- /dev/null
+++ b/pkgs/by-name/so/sourcemapper/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "sourcemapper";
+  version = "0-unstable-2024-03-22";
+
+  src = fetchFromGitHub {
+    owner = "denandz";
+    repo = "sourcemapper";
+    rev = "467916e59f9f28f2df3c2fb209db32dabd057c92";
+    hash = "sha256-JuP8ElLyG+FynH0YYZqpZejbAwcCq5d9lj5hJYGW7+g=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Extract JavaScript source trees from Sourcemap files";
+    homepage = "https://github.com/denandz/sourcemapper";
+    license = lib.licenses.bsd3;
+    mainProgram = "sourcemapper";
+    maintainers = with lib.maintainers; [
+      emilytrau
+      crem
+    ];
+  };
+}
