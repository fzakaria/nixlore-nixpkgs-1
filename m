From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tboot: fix build for gcc 14
Date: Mon, 10 Mar 2025 00:15:34 +0000
Message-ID: <388574.patch.e55fda1ae7f9@nixpkgs.nixlore.dev>
In-Reply-To: <388574@nixpkgs.nixlore.dev>
References: <388574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388574/commits/e55fda1ae7f9127a44a4d7c7a5151e286601cde7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tboot/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tb/tboot/package.nix b/pkgs/by-name/tb/tboot/package.nix
index a553c9d7ca7d..c7425eaaa18a 100644
--- a/pkgs/by-name/tb/tboot/package.nix
+++ b/pkgs/by-name/tb/tboot/package.nix
@@ -34,6 +34,13 @@ stdenv.mkDerivation rec {
     substituteInPlace docs/Makefile --replace /usr/share /share
   '';
 
+  postPatch = ''
+    # compute the allocated size from the pointed type, to avoid the warning
+    substituteInPlace lcptools-v2/pconf_legacy.c \
+      --replace-fail "digest = malloc(SHA1_DIGEST_SIZE);" \
+        "digest = malloc(sizeof *digest);"
+  '';
+
   installFlags = [ "DESTDIR=$(out)" ];
 
   meta = with lib; {
