From: "fqidz" <faidz.arante@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honggfuzz: fix broken includes path for hfuzz-cc
Date: Sun, 16 Mar 2025 20:11:12 +0000
Message-ID: <390478.patch.61bf49c70189@nixpkgs.nixlore.dev>
In-Reply-To: <390478@nixpkgs.nixlore.dev>
References: <390478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390478/commits/61bf49c70189d4bcee2a1092325d568896966091
X-GitHub-Login: fqidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/honggfuzz/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/honggfuzz/default.nix b/pkgs/tools/security/honggfuzz/default.nix
index 3515430b965c..945020445950 100644
--- a/pkgs/tools/security/honggfuzz/default.nix
+++ b/pkgs/tools/security/honggfuzz/default.nix
@@ -41,7 +41,13 @@ stdenv.mkDerivation rec {
   # Fortify causes build failures: 'str*' defined both normally and as 'alias' attribute
   hardeningDisable = [ "fortify" ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "PREFIX=$(out)"
+    # hfuzz-cc can only find 'includes' folder (instead of 'include')
+    # Defined here: https://github.com/google/honggfuzz/blob/defed1013fdacd7090617ecc1ced8bdcc3c617d6/hfuzz_cc/hfuzz-cc.c#L273
+    "INC_PATH=$(PREFIX)/includes"
+    "HFUZZ_INC=$(out)"
+  ];
 
   postInstall = ''
     mkdir -p $out/lib
