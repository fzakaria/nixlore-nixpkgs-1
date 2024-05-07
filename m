From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xml-tooling-c: fix build for darwin
Date: Tue, 07 May 2024 05:06:43 +0000
Message-ID: <309739.patch.880c043c3ed9@nixpkgs.nixlore.dev>
In-Reply-To: <309739@nixpkgs.nixlore.dev>
References: <309739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309739/commits/880c043c3ed96fbe14ce5ec68bc3005c65bdc738
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test nativeBuildInputs
---
 pkgs/by-name/xm/xml-tooling-c/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xml-tooling-c/package.nix b/pkgs/by-name/xm/xml-tooling-c/package.nix
index 439f7e64899b..c3ba0393db9b 100644
--- a/pkgs/by-name/xm/xml-tooling-c/package.nix
+++ b/pkgs/by-name/xm/xml-tooling-c/package.nix
@@ -10,6 +10,7 @@
   log4shib,
   xercesc,
   xml-security-c,
+  darwin
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +30,11 @@ stdenv.mkDerivation rec {
     log4shib
     xercesc
     xml-security-c
-  ];
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+     CoreFoundation
+     CoreServices
+     SystemConfiguration
+  ]);
 
   nativeBuildInputs = [
     autoreconfHook
