From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdigidocpp: drop xercesc and xsd
Date: Wed, 02 Apr 2025 17:50:20 +0000
Message-ID: <395543.patch.7547b023fbbd@nixpkgs.nixlore.dev>
In-Reply-To: <395543@nixpkgs.nixlore.dev>
References: <395543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395543/commits/7547b023fbbd5ef7a9d70626693189478885d9bd
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/open-eid/libdigidocpp/commit/79d700149c349bd0d44a2b35e0181d1ff149230f,
libdigidoc doesn't need xercesc and xsd anymore.

It now uses libxml2/xmsec1.
---
 pkgs/by-name/li/libdigidocpp/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/li/libdigidocpp/package.nix b/pkgs/by-name/li/libdigidocpp/package.nix
index 2a1c015910a4..9788e8c092f8 100644
--- a/pkgs/by-name/li/libdigidocpp/package.nix
+++ b/pkgs/by-name/li/libdigidocpp/package.nix
@@ -9,9 +9,7 @@
   pcsclite,
   opensc,
   openssl,
-  xercesc,
   pkg-config,
-  xsd,
   zlib,
   xmlsec,
   xxd,
@@ -38,8 +36,6 @@ stdenv.mkDerivation rec {
     pcsclite
     opensc
     openssl
-    xercesc
-    xsd
     zlib
     xmlsec
   ];
