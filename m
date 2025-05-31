From: "matthiasdotsh" <git@matthias.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kaldi: add openfst patch for building with gcc14
Date: Sat, 31 May 2025 15:11:14 +0000
Message-ID: <412689.patch.e60281d17116@nixpkgs.nixlore.dev>
In-Reply-To: <412689@nixpkgs.nixlore.dev>
References: <412689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412689/commits/e60281d1711680a52cc1fa8fc9d365849e0da3b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcunat kept the git authorship to the author of the openfst patch

(cherry picked from commit 3b26e40c5cf5d2847691807f2be8f2c8821768d7)
---
 pkgs/by-name/ka/kaldi/gcc14.patch | 24 ++++++++++++++++++++++++
 pkgs/by-name/ka/kaldi/package.nix |  4 +++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ka/kaldi/gcc14.patch

diff --git a/pkgs/by-name/ka/kaldi/gcc14.patch b/pkgs/by-name/ka/kaldi/gcc14.patch
new file mode 100644
index 000000000000..0798f7d17c93
--- /dev/null
+++ b/pkgs/by-name/ka/kaldi/gcc14.patch
@@ -0,0 +1,24 @@
+From 580bd3f0fea7ddc913329537070ab08fd3bf6033 Mon Sep 17 00:00:00 2001
+From: matthiasdotsh <git@matthias.sh>
+Date: Mon, 26 May 2025 11:22:01 +0200
+Subject: [PATCH] Fix build for gcc >=14
+
+---
+ src/include/fst/fst.h | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/include/fst/fst.h b/src/include/fst/fst.h
+index 20e6bb3..2cb1364 100644
+--- a/src/include/fst/fst.h
++++ b/src/include/fst/fst.h
+@@ -652,8 +652,8 @@ class FstImpl {
+   FstImpl &operator=(const FstImpl<Arc> &impl) {
+     properties_ = impl.properties_;
+     type_ = impl.type_;
+-    isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
+-    osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
++    isymbols_ = impl.isymbols_ ? std::unique_ptr<fst::SymbolTable>(impl.isymbols_->Copy()) : nullptr;
++    osymbols_ = impl.osymbols_ ? std::unique_ptr<fst::SymbolTable>(impl.osymbols_->Copy()) : nullptr;
+     return *this;
+   }
+
diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index a689696c3b6a..235a84dd5338 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -69,7 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
         owner = "kkm000";
         repo = "openfst";
         rev = "338225416178ac36b8002d70387f5556e44c8d05";
-        hash = "sha256-MGEUuw7ex+WcujVdxpO2Bf5sB6Z0edcAeLGqW/Lo1Hs=";
+        hash = "sha256-y1E6bQgBfYt1Co02UutOyEM2FnETuUl144tHwypiX+M=";
+        # https://github.com/kkm000/openfst/issues/59
+        postFetch = ''(cd "$out"; patch -p1 < '${./gcc14.patch}')'';
       };
     };
 
