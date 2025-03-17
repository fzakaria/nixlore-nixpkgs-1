From: "yuanyuyuan" <az6980522@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: wireshark include path
Date: Mon, 17 Mar 2025 04:59:28 +0000
Message-ID: <390573.patch.3163133ce596@nixpkgs.nixlore.dev>
In-Reply-To: <390573@nixpkgs.nixlore.dev>
References: <390573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390573/commits/3163133ce59654a26088b046d77a175241f12327
X-GitHub-Login: YuanYuYuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index d50dbf09c5d2..29fd0b870575 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -157,6 +157,10 @@ stdenv.mkDerivation rec {
 
   cmakeFlags =
     [
+      # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
+      # (setting it to an absolute path causes include files to go to $out/$out/include,
+      #  because the absolute path is interpreted with root at $out).
+      "-DCMAKE_INSTALL_INCLUDEDIR=include"
       "-DBUILD_wireshark=${if withQt then "ON" else "OFF"}"
       # Fix `extcap` and `plugins` paths. See https://bugs.wireshark.org/bugzilla/show_bug.cgi?id=16444
       "-DCMAKE_INSTALL_LIBDIR=lib"
