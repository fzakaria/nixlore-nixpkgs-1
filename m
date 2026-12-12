From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kassert: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:50:06 +0000
Message-ID: <601282.patch.53e9ac40aeb3@nixpkgs.nixlore.dev>
In-Reply-To: <601282@nixpkgs.nixlore.dev>
References: <601282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601282/commits/53e9ac40aeb321a27300fe9bc02a19e76d0291b6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kassert/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kassert/package.nix b/pkgs/by-name/ka/kassert/package.nix
index 9ffdccde0198..b42d4e3972f9 100644
--- a/pkgs/by-name/ka/kassert/package.nix
+++ b/pkgs/by-name/ka/kassert/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5UndFUhKtHPFPLfYP0EI/r+eoAptcQBheznALfxh27s=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
@@ -28,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  nativeCheckInputs = [ gtest ];
+  checkInputs = [ gtest ];
 
   meta = {
     description = "Karlsruhe assertion library for C++";
