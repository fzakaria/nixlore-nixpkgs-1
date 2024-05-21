From: "alina sireneva" <alina@tei.su>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jikespg: fixed darwin build
Date: Tue, 21 May 2024 11:19:24 +0000
Message-ID: <313371.patch.567125c65ad1@nixpkgs.nixlore.dev>
In-Reply-To: <313371@nixpkgs.nixlore.dev>
References: <313371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313371/commits/567125c65ad1b38ace66f0c4d1434a96ade039d5
X-GitHub-Login: teidesu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/jikespg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/jikespg/default.nix b/pkgs/development/tools/parsing/jikespg/default.nix
index aec4682cec2e..1c67521608b5 100644
--- a/pkgs/development/tools/parsing/jikespg/default.nix
+++ b/pkgs/development/tools/parsing/jikespg/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
-    substituteInPlace Makefile --replace "gcc" "${stdenv.cc.targetPrefix}cc"
+    substituteInPlace Makefile --replace-fail "gcc" "${stdenv.cc.targetPrefix}cc ${lib.optionalString stdenv.isDarwin "-std=c89"}"
   '';
 
   sourceRoot = "jikespg/src";
