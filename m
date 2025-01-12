From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/46] Create default.nix
Date: Sun, 12 Jan 2025 22:47:52 +0000
Message-ID: <373307.patch.de0287e0c13f@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/de0287e0c13fa4d3eb4501c94d8ce4b1dbd06693
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding matrix coqpackage
---
 .../coq-modules/matrix/default.nix            | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/development/coq-modules/matrix/default.nix

diff --git a/pkgs/development/coq-modules/matrix/default.nix b/pkgs/development/coq-modules/matrix/default.nix
new file mode 100644
index 000000000000..b35a39c0eaab
--- /dev/null
+++ b/pkgs/development/coq-modules/matrix/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  mkCoqDerivation,
+  coq
+}:
+mkCoqDerivation {
+  pname = "matrix-coq";
+  owner = "zhengpushi";
+  defaultVersion = "1.0.6";
+  release = {
+    "1.0.6".sha256 = "sha256-Myxwy749ZCBpqia6bf91cMTyJn0nRzXskD7Ue8kc37c="
+  };
+  releaseRev = v: "v${v}";
+  installPhase = ''
+    make -f Makefile.coq COQMF_COQLIB=$out/lib/coq/${coq.coq-version}/ install
+  '';
+  meta = {
+    homepage = "https://github.com/zhengpushi/CoqMatrix";
+    description = "Matrix math";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ damhiya ];
+  };
+}
