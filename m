From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wasmer: mark withLLVM broken
Date: Tue, 27 Aug 2024 11:43:01 +0000
Message-ID: <337692.patch.cffc04f3b2cc@nixpkgs.nixlore.dev>
In-Reply-To: <337692@nixpkgs.nixlore.dev>
References: <337692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337692/commits/cffc04f3b2cc68ee77728bf3eb31880c004b8e2c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/wasmer/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
index e821bd063d9d..f75b5bed48ca 100644
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ b/pkgs/development/interpreters/wasmer/default.nix
@@ -8,7 +8,7 @@
 , CoreFoundation
 , SystemConfiguration
 , Security
-, withLLVM ? !stdenv.hostPlatform.isDarwin
+, withLLVM ? false
 , withSinglepass ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64)
 }:
 
@@ -69,5 +69,8 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://wasmer.io/";
     license = licenses.mit;
     maintainers = with maintainers; [ Br1ght0ne shamilton nickcao ];
+    # error: multiple fields are never read
+    #    --> lib/compiler-llvm/src/translator/intrinsics.rs:141:9
+    broken = withLLVM;
   };
 }
