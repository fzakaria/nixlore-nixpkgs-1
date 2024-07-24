From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] usbutils: build and install usbreset
Date: Wed, 24 Jul 2024 13:21:58 +0000
Message-ID: <329651.patch.64c6d5f183c5@nixpkgs.nixlore.dev>
In-Reply-To: <329651@nixpkgs.nixlore.dev>
References: <329651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329651/commits/64c6d5f183c59122c2ef53ccc81f24f9cc657163
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbutils/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/usbutils/default.nix b/pkgs/os-specific/linux/usbutils/default.nix
index 4e64f394d82f..c0b713ca9047 100644
--- a/pkgs/os-specific/linux/usbutils/default.nix
+++ b/pkgs/os-specific/linux/usbutils/default.nix
@@ -20,8 +20,14 @@ stdenv.mkDerivation rec {
   buildInputs = [ libusb1 python3 ];
 
   outputs = [ "out" "man" "python" ];
+
+  postBuild = ''
+    $CC $NIX_CFLAGS -o usbreset usbreset.c
+  '';
+
   postInstall = ''
     moveToOutput "bin/lsusb.py" "$python"
+    install -Dm555 usbreset -t $out/bin
   '';
 
   meta = with lib; {
