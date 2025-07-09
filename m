From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgcrypt: 2.10.3 -> 2.11.1
Date: Wed, 09 Jul 2025 14:24:46 +0000
Message-ID: <423797.patch.b451304b4556@nixpkgs.nixlore.dev>
In-Reply-To: <423797@nixpkgs.nixlore.dev>
References: <423797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423797/commits/b451304b4556fbe5a3aa4f3048568abdfa97ff27
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog: https://dev.gnupg.org/source/libgcrypt/browse/master/NEWS

Notable changes:
- added PQC algorithm support
- Fix EdDSA secret key check.
- Fix decoding of PKCS#1-v1.5 and OAEP padding.
- Allow use of PKCS#1-v1.5 with SHA3 algorithms.
- Fix AESWRAP padding length check.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/li/libgcrypt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
index 07be13a7ed67..248fa0db55bc 100644
--- a/pkgs/by-name/li/libgcrypt/package.nix
+++ b/pkgs/by-name/li/libgcrypt/package.nix
@@ -17,11 +17,11 @@ assert enableCapabilities -> stdenv.hostPlatform.isLinux;
 
 stdenv.mkDerivation rec {
   pname = "libgcrypt";
-  version = "1.10.3";
+  version = "1.11.1";
 
   src = fetchurl {
     url = "mirror://gnupg/libgcrypt/${pname}-${version}.tar.bz2";
-    hash = "sha256-iwhwiXrFrGfe1Wjc+t9Flpz6imvrD9YK8qnq3Coycqo=";
+    hash = "sha256-JOkckSOkbFToNx86OiUC8RmPKJP7+/Wa+VvBwhSZsA4=";
   };
 
   outputs = [
