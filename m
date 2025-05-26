From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: kaldi: fix build
Date: Mon, 26 May 2025 14:53:32 +0000
Message-ID: <410200.c2910007601@nixpkgs.nixlore.dev>
In-Reply-To: <410200@nixpkgs.nixlore.dev>
References: <410200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410200#issuecomment-2910007601
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some futher investigations and it looks like the root of the error is
```bash
/nix/store/xb8h6kfjbqclshgxq5ikh9maavxn3z1g-source/src/include/fst/fst.h:655:59: error: no match for 'operator=' (operand types are 'std::unique_ptr<fst::SymbolTable>' and 'fst::SymbolTable*')
  655 |     isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
      |                                                           ^~~~~~~
```
With the following patch openfst builds fine when compiling in a dev shell:
```bash
$ cat pkgs/by-name/ka/kaldi/0001-Fix-build-for-gcc-14.patch
From 580bd3f0fea7ddc913329537070ab08fd3bf6033 Mon Sep 17 00:00:00 2001
From: matthiasdotsh <git@matthias.sh>
Date: Mon, 26 May 2025 11:22:01 +0200
Subject: [PATCH] Fix build for gcc >=14

---
 src/include/fst/fst.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/src/include/fst/fst.h b/src/include/fst/fst.h
index 20e6bb3..2cb1364 100644
--- a/src/include/fst/fst.h
+++ b/src/include/fst/fst.h
@@ -652,8 +652,8 @@ class FstImpl {
   FstImpl &operator=(const FstImpl<Arc> &impl) {
     properties_ = impl.properties_;
     type_ = impl.type_;
-    isymbols_ = impl.isymbols_ ? impl.isymbols_->Copy() : nullptr;
-    osymbols_ = impl.osymbols_ ? impl.osymbols_->Copy() : nullptr;
+    isymbols_ = impl.isymbols_ ? std::unique_ptr<fst::SymbolTable>(impl.isymbols_->Copy()) : nullptr;
+    osymbols_ = impl.osymbols_ ? std::unique_ptr<fst::SymbolTable>(impl.osymbols_->Copy()) : nullptr;
     return *this;
   }

--
2.49.0
```
Compile in a devshell
```bash
git clone https://github.com/kkm000/openfst
cd openfst
git checkout 338225416178ac36b8002d70387f5556e44c8d05
# Apply patch
nix-shell -p gcc automake115x  autoconf perl --pure
# gcc --version # gcc (GCC) 14.2.1 20250322
./configure
make
```
Can someone kindly give me a tip or help me with how I can add this to the Kaldi nix package?
