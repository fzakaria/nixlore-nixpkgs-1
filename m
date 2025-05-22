From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildMozillaMach: improve the icu version switch
Date: Thu, 22 May 2025 09:27:30 +0000
Message-ID: <409687.patch.9b5b48ed182f@nixpkgs.nixlore.dev>
In-Reply-To: <409687@nixpkgs.nixlore.dev>
References: <409687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409687/commits/9b5b48ed182fb2b4810810b00e422d32a23f739d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/297102140/nixlog/1/tail
---
 pkgs/applications/networking/browsers/firefox/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 0d40b5fe8d46..5e2fc0ea0ba5 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -556,7 +556,7 @@ buildStdenv.mkDerivation {
       zip
       zlib
     ]
-    ++ [ (if (lib.versionAtLeast version "138") then icu76 else icu73) ]
+    ++ [ (if (lib.versionAtLeast version "137") then icu76 else icu73) ]
     ++ lib.optionals (lib.versionOlder version "136") [ libpng ]
     ++ [
       (
