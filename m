From: "mingmingrr" <12855406+mingmingrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picotool: add udev rules
Date: Sun, 05 Nov 2023 05:19:03 +0000
Message-ID: <265576.patch.54ea3c518b55@nixpkgs.nixlore.dev>
In-Reply-To: <265576@nixpkgs.nixlore.dev>
References: <265576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265576/commits/54ea3c518b55b79ad7e893cb40c0c4278151c606
X-GitHub-Login: mingmingrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/picotool/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/picotool/default.nix b/pkgs/development/tools/picotool/default.nix
index 0f4300fc67ce..03d3d440c297 100644
--- a/pkgs/development/tools/picotool/default.nix
+++ b/pkgs/development/tools/picotool/default.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
   cmakeFlags = [ "-DPICO_SDK_PATH=${pico-sdk}/lib/pico-sdk" ];
 
+  postInstall = ''
+    install -Dm444 ../udev/99-picotool.rules -t $out/etc/udev/rules.d
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/raspberrypi/picotool";
     description = "Tool for interacting with a RP2040 device in BOOTSEL mode, or with a RP2040 binary";
