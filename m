From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakeroot: add patch fixing the charset of addendum files
Date: Sun, 21 Jul 2024 14:45:12 +0000
Message-ID: <328928.patch.4093e7179346@nixpkgs.nixlore.dev>
In-Reply-To: <328928@nixpkgs.nixlore.dev>
References: <328928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328928/commits/4093e7179346b3226137fb3790c72ab34c1cf872
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://hydra.nixos.org/build/267048509
Log:
```
Malformed encoding while reading from file
/build/source/doc/../doc/po4a/addendum.1.es with charset UTF-8: UTF-8 "\xF3"
does not map to Unicode at
/nix/store/535nm0g69jvkfmk5dg0i6j6kj3hxj1zw-perl5.38.2-po4a-0.71/lib/perl5/s
ite_perl/Locale/Po4a/TransTractor.pm line 619.
```
---
 pkgs/tools/system/fakeroot/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/system/fakeroot/default.nix b/pkgs/tools/system/fakeroot/default.nix
index c18ea4f851c9..8c98bc646d26 100644
--- a/pkgs/tools/system/fakeroot/default.nix
+++ b/pkgs/tools/system/fakeroot/default.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://git.alpinelinux.org/aports/plain/main/fakeroot/fakeroot-no64.patch?id=f68c541324ad07cc5b7f5228501b5f2ce4b36158";
       sha256 = "sha256-NCDaB4nK71gvz8iQxlfaQTazsG0SBUQ/RAnN+FqwKkY=";
     })
+    (fetchpatch {
+      name = "addendum-charset-conversion.patch";
+      url = "https://salsa.debian.org/clint/fakeroot/-/commit/b769fb19fd89d696a5e0fd70b974f833f6a0655a.patch";
+      hash = "sha256-3z1g+xzlyTpa055kpsoumP/E8srDlZss6B7Fv5A0QkU=";
+    })
   ];
 
   nativeBuildInputs = [ autoreconfHook po4a ];
