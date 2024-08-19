From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: enable parallel building
Date: Mon, 19 Aug 2024 19:23:06 +0000
Message-ID: <335886.patch.55aa08e3cc76@nixpkgs.nixlore.dev>
In-Reply-To: <335886@nixpkgs.nixlore.dev>
References: <335886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335886/commits/55aa08e3cc7633ad98755cf95ffd27c5a7bc83e0
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/telegram-desktop/default.nix    | 2 ++
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix     | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 15fe94878fc7..0d539f839cfa 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./scheme.patch
   ];
 
+  enableParallelBuilding = true;
+
   postPatch = lib.optionalString stdenv.isLinux ''
     substituteInPlace Telegram/ThirdParty/libtgvoip/os/linux/AudioInputALSA.cpp \
       --replace-fail '"libasound.so.2"' '"${alsa-lib}/lib/libasound.so.2"'
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 20ec6f33c200..28ed6994d14c 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation {
     fetchSubmodules = true;
   };
 
+  enableParallelBuilding = true;
+
   outputs = [
     "out"
     "dev"
