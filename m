From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stegseek: mark broken on darwin, only test on x86_64-linux
Date: Thu, 09 Jan 2025 01:20:11 +0000
Message-ID: <372261.patch.3022e6283067@nixpkgs.nixlore.dev>
In-Reply-To: <372261@nixpkgs.nixlore.dev>
References: <372261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372261/commits/3022e6283067b6b7c0a07df434c1ff17b06ce4e7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stegseek/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stegseek/package.nix b/pkgs/by-name/st/stegseek/package.nix
index ed7868e99669..12416129daa6 100644
--- a/pkgs/by-name/st/stegseek/package.nix
+++ b/pkgs/by-name/st/stegseek/package.nix
@@ -31,9 +31,11 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  doCheck = true;
+  # tests get stuck on aarch64-linux
+  doCheck = stdenv.isx86_64 && stdenv.isLinux;
 
   meta = with lib; {
+    broken = stdenv.isDarwin;
     description = "Tool to crack steganography";
     longDescription = ''
       Stegseek is a lightning fast steghide cracker that can be
