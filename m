From: "Morgan Helton" <morgan@imubit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: fix liblinear path on darwin
Date: Wed, 04 Sep 2024 03:01:59 +0000
Message-ID: <339398.patch.cd3a33baba48@nixpkgs.nixlore.dev>
In-Reply-To: <339398@nixpkgs.nixlore.dev>
References: <339398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339398/commits/cd3a33baba483bbb8ffd492867f6a652f9055b31
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index 6b6a83c7eae9..62b8c0ae0d0d 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
     install -m 444 -D nselib/data/passwords.lst $out/share/wordlists/nmap.lst
   '';
 
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change liblinear.so.5 ${liblinear.out}/lib/liblinear.5.dylib $out/bin/nmap
+  '';
+
   makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "AR=${stdenv.cc.bintools.targetPrefix}ar"
     "RANLIB=${stdenv.cc.bintools.targetPrefix}ranlib"
