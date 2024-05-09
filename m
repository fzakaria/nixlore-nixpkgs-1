From: "Bintang" <bintangadiputrapratama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 4.0.2 -> 4.3.0
Date: Thu, 09 May 2024 07:33:01 +0000
Message-ID: <310286.patch.e8680f6e3ee1@nixpkgs.nixlore.dev>
In-Reply-To: <310286@nixpkgs.nixlore.dev>
References: <310286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310286/commits/e8680f6e3ee1cfeb2c1a9b53755db3a81e8a9c40
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keymapper/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
index 8886f5b691a6..874a651b66a7 100644
--- a/pkgs/tools/inputmethods/keymapper/default.nix
+++ b/pkgs/tools/inputmethods/keymapper/default.nix
@@ -9,17 +9,19 @@
 , udev
 , wayland
 , libxkbcommon
+, gtk3
+, libappindicator
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "4.0.2";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     rev = finalAttrs.version;
-    hash = "sha256-a9CuLchSSfS4w3pZylzdiUr/llMsuU2qDR3mJrAupZk=";
+    hash = "sha256-QfISsRm0j/VoTmpDQes5XQooXHcmjqRD/WS/nvPDl00=";
   };
 
   # all the following must be in nativeBuildInputs
@@ -32,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     libusb1
     libxkbcommon
+    gtk3
+    libappindicator
   ];
 
   meta = {
