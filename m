From: "Felipe Silva" <git@felipeqq2.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isync: use `finalAttrs` pattern
Date: Fri, 02 Aug 2024 16:27:22 +0000
Message-ID: <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
In-Reply-To: <331813@nixpkgs.nixlore.dev>
References: <331813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331813/commits/0d0de679ced9018eac617479e7ac014bc19ee440
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/isync/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
index b2933ab2e475..a3e035c30030 100644
--- a/pkgs/tools/networking/isync/default.nix
+++ b/pkgs/tools/networking/isync/default.nix
@@ -6,17 +6,17 @@
 , withCyrusSaslXoauth2 ? false, cyrus-sasl-xoauth2, makeWrapper
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "isync";
   version = "1.5.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/isync/${pname}-${version}.tar.gz";
-    sha256 = "oMgeEJOHvyedoWFFMQM5nneUav7PXFH5QTxedzVX940=";
+    url = "mirror://sourceforge/isync/isync-${finalAttrs.version}.tar.gz";
+    hash = "sha256-oMgeEJOHvyedoWFFMQM5nneUav7PXFH5QTxedzVX940=";
   };
 
-
   # Fixes "Fatal: buffer too small" error
+  # see https://sourceforge.net/p/isync/mailman/isync-devel/thread/87fsevvebj.fsf%40steelpick.2x.cz/
   env.NIX_CFLAGS_COMPILE = "-DQPRINTF_BUFF=4000";
 
   nativeBuildInputs = [ pkg-config perl ]
@@ -44,4 +44,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ primeos ];
     mainProgram = "mbsync";
   };
-}
+})
