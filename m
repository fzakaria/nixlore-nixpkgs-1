From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/46] Delete pkgs/development/coq-modules/matrix directory
Date: Sun, 12 Jan 2025 22:47:58 +0000
Message-ID: <373307.patch.dcb856693cef@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/dcb856693cef6cb0c75ec6e0a71e2eadbd4451c7
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/matrix/default.nix            | 23 -------------------
 1 file changed, 23 deletions(-)
 delete mode 100644 pkgs/development/coq-modules/matrix/default.nix

diff --git a/pkgs/development/coq-modules/matrix/default.nix b/pkgs/development/coq-modules/matrix/default.nix
deleted file mode 100644
index d00db52893a8..000000000000
--- a/pkgs/development/coq-modules/matrix/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  mkCoqDerivation,
-  coq
-}:
-mkCoqDerivation {
-  pname = "matrix";
-  owner = "zhengpushi";
-  defaultVersion = "1.0.6";
-  release = {
-    "1.0.6".sha256 = "sha256-Myxwy749ZCBpqia6bf91cMTyJn0nRzXskD7Ue8kc37c="
-  };
-  releaseRev = v: "v${v}";
-  installPhase = ''
-    make -f Makefile.coq COQMF_COQLIB=$out/lib/coq/${coq.coq-version}/ install
-  '';
-  meta = {
-    homepage = "https://github.com/zhengpushi/CoqMatrix";
-    description = "Matrix math";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ damhiya ];
-  };
-}
