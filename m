From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golex: init at 1.1.0
Date: Sun, 29 Sep 2024 16:31:47 +0000
Message-ID: <345323.patch.d924b523e0bb@nixpkgs.nixlore.dev>
In-Reply-To: <345323@nixpkgs.nixlore.dev>
References: <345323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345323/commits/d924b523e0bb70e7f4e07cdc431a3d30f4ac419d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golex/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/go/golex/package.nix

diff --git a/pkgs/by-name/go/golex/package.nix b/pkgs/by-name/go/golex/package.nix
new file mode 100644
index 000000000000..99884d4d2d02
--- /dev/null
+++ b/pkgs/by-name/go/golex/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  fetchpatch2,
+}:
+
+buildGoModule rec {
+  pname = "golex";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    owner = "cznic";
+    repo = "golex";
+    rev = "v${version}";
+    hash = "sha256-0Z2oE00vGnH2BBNmKAjRhy//fEbT5AQ+CKLIUr+NPwY=";
+  };
+
+  patches = [
+    # fix a unicode mismatch to make test pass
+    (fetchpatch2 {
+      url = "https://gitlab.com/cznic/golex/-/commit/a735a3b62b5fb36a715ba4e280270f9ca91c5e59.patch";
+      hash = "sha256-Q/Vyh91IwL3ConWpJU0akslkaVhHTkBmrMbmDVU3Txs=";
+    })
+  ];
+
+  vendorHash = "sha256-Ig4cxZepvmI1EH0j2fuQ33jHOLWfS40UE+A4UHdo8oE=";
+
+  meta = {
+    description = "Lex/flex like utility rendering .l formated data to Go source code";
+    homepage = "https://pkg.go.dev/modernc.org/golex";
+    license = lib.licenses.bsd3;
+    mainProgram = "golex";
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
