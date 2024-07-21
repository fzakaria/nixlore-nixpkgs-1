From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nmap: don't compile with included libinear & zlib
Date: Sun, 21 Jul 2024 18:38:03 +0000
Message-ID: <328957.patch.271ef65cb88d@nixpkgs.nixlore.dev>
In-Reply-To: <328957@nixpkgs.nixlore.dev>
References: <328957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328957/commits/271ef65cb88de00e25afabec5e94147de50ebdaa
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index 0c1e33219f22..6b6a83c7eae9 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -7,7 +7,9 @@
   openssl,
   lua5_4,
   pcre2,
+  liblinear,
   libssh2,
+  zlib,
   withLua ? true,
 }:
 
@@ -29,7 +31,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     (if withLua then "--with-liblua=${lua5_4}" else "--without-liblua")
-    "--with-liblinear=included"
     "--without-ndiff"
     "--without-zenmap"
   ];
@@ -47,9 +48,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     pcre2
+    liblinear
     libssh2
     libpcap
     openssl
+    zlib
   ];
 
   enableParallelBuilding = true;
