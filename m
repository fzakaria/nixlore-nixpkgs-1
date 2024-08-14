From: "Victor Nilsson" <victor.nilsson@etraveligroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lastpass-cli: v1.3.6 -> v1.6.0
Date: Wed, 14 Aug 2024 20:08:29 +0000
Message-ID: <334703.patch.16ba8c917915@nixpkgs.nixlore.dev>
In-Reply-To: <334703@nixpkgs.nixlore.dev>
References: <334703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334703/commits/16ba8c917915b9ff0004276931c19be73f060cd3
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lastpass/lastpass-cli/releases/tag/v1.6.0
---
 pkgs/tools/security/lastpass-cli/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/security/lastpass-cli/default.nix b/pkgs/tools/security/lastpass-cli/default.nix
index 9da88fc62254..cf35a16d029d 100644
--- a/pkgs/tools/security/lastpass-cli/default.nix
+++ b/pkgs/tools/security/lastpass-cli/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, fetchpatch
 , asciidoc
 , cmake
 , docbook_xsl
@@ -15,25 +14,15 @@
 
 stdenv.mkDerivation rec {
   pname = "lastpass-cli";
-  version = "1.3.6";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "lastpass";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-ntUBwZ0bVkkpvWK/jQBkLNpCYEDI14/ki0cLwYpEWXk=";
+    sha256 = "sha256-F/E8Y9aSkx5fhra+ppVsO/NXP28RF+QoGBzUccTfjRQ=";
   };
 
-  patches = [
-    # Pull fix pending upstream inclusion for -fno-common toolchains:
-    #   https://github.com/lastpass/lastpass-cli/pull/576
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/lastpass/lastpass-cli/commit/e3311cebdb29a3267843cf656a32f01c5062897e.patch";
-      sha256 = "1yjx2p98nb3n8ywc9lhf2zal5fswawb5i6lgnicdin23zngff5l8";
-    })
-  ];
-
   nativeBuildInputs = [ asciidoc cmake docbook_xsl pkg-config ];
 
   buildInputs = [
@@ -57,6 +46,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/lastpass/lastpass-cli";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = [ ];
+    maintainers = with maintainers; [ vinylen ];
   };
 }
