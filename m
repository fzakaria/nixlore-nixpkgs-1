From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarts: init at 0.1.16-unstable-2025-05-04
Date: Sat, 26 Apr 2025 18:35:05 +0000
Message-ID: <402096.patch.e2b9a8d3269a@nixpkgs.nixlore.dev>
In-Reply-To: <402096@nixpkgs.nixlore.dev>
References: <402096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402096/commits/e2b9a8d3269aa8c80d64079ff8037f8f1b7bc36d
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarts/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ta/tarts/package.nix

diff --git a/pkgs/by-name/ta/tarts/package.nix b/pkgs/by-name/ta/tarts/package.nix
new file mode 100644
index 000000000000..e6c8cbb5051b
--- /dev/null
+++ b/pkgs/by-name/ta/tarts/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage {
+  pname = "tarts";
+  version = "0.1.16-unstable-2025-05-04";
+
+  src = fetchFromGitHub {
+    owner = "oiwn";
+    repo = "tarts";
+    rev = "8560a63dda8e5ffd5fdd96a1f7687f8f12d36022";
+    hash = "sha256-d06FL0khcI2LUMbrUo3tmQn97pNFIVefPWlxWFSUJ+E=";
+  };
+
+  cargoHash = "sha256-DLIBVl7CzhEYjAnkJmLHSlUoXCNos8YPHfSz9rs99/8=";
+
+  meta = {
+    description = "Screen saves and visual effects for your terminal";
+    homepage = "https://github.com/oiwn/tarts";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.awwpotato ];
+    mainProgram = "tarts";
+  };
+}
