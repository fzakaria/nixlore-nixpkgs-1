From: "Greg Hale" <imalsogreg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgen: init at 0-unstable-2023-07-02
Date: Thu, 23 May 2024 13:50:44 +0000
Message-ID: <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
In-Reply-To: <313991@nixpkgs.nixlore.dev>
References: <313991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313991/commits/62d4e3b7e84798d034a19beb0ca34f1d938937db
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgen/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/xg/xgen/package.nix

diff --git a/pkgs/by-name/xg/xgen/package.nix b/pkgs/by-name/xg/xgen/package.nix
new file mode 100644
index 000000000000..4009c2399826
--- /dev/null
+++ b/pkgs/by-name/xg/xgen/package.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+
+buildGoModule rec {
+  pname = "xgen";
+
+  # This is a pseudoversion including the fetch date and git hash.
+  # The upstream project does not provide official releases or version tags.
+  version = "v0-unstable-2023-07-02";
+
+  src = fetchFromGitHub {
+    owner = "xuri";
+    repo = "xgen";
+    rev = "db840e1a460537cf4f90c2a88cffe11ef354dd9f";
+    sha256 = "sha256-S5F7I6rDxtLSVlq7VLJkfghX+scudK9WZmOcDHmehM8=";
+  };
+
+  vendorHash = "sha256-YU/iQnZs4/oUiJw3syW1jxEpeQLyOMElsjzWCNsucds=";
+
+  meta = with lib; {
+    description = "A XSD to Go/C/Java/Rust/TypeScript code generator";
+    homepage = "https://github.com/xuri/xgen";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ imalsogreg ];
+    mainProgram = "xgen";
+  };
+}
+
