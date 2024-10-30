From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] kotatogram-desktop: move protobuf dependency from tg_owt to kotatogram-desktop
Date: Wed, 30 Oct 2024 11:51:25 +0000
Message-ID: <352359.patch.e8de72505173@nixpkgs.nixlore.dev>
In-Reply-To: <352359@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359/commits/e8de72505173f9687010b5effa0c95798aef1b46
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's where it's really used
---
 .../instant-messengers/telegram/kotatogram-desktop/default.nix  | 2 ++
 .../instant-messengers/telegram/kotatogram-desktop/tg_owt.nix   | 2 --
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index b4507e680aa0..6b2727c7267e 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -18,6 +18,7 @@
 , lz4
 , xxHash
 , ffmpeg
+, protobuf
 , openalSoft
 , minizip
 , libopus
@@ -108,6 +109,7 @@ stdenv.mkDerivation rec {
     microsoft-gsl
     boost
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    protobuf
     qtwayland
     kcoreaddons
     alsa-lib
diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
index b78b071011fe..9b6f64cbbd59 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
@@ -10,7 +10,6 @@
 , openssl
 , libopus
 , ffmpeg
-, protobuf
 , openh264
 , crc32c
 , libvpx
@@ -72,7 +71,6 @@ stdenv.mkDerivation {
     openssl
     libopus
     ffmpeg
-    protobuf
     openh264
     crc32c
     libvpx
