From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] telegram-desktop: restore build on Hydra
Date: Wed, 24 Jan 2024 19:45:02 +0000
Message-ID: <283577.patch.19d7ad59e1b1@nixpkgs.nixlore.dev>
In-Reply-To: <283577@nixpkgs.nixlore.dev>
References: <283577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283577/commits/19d7ad59e1b17a09f371b26e9867f89715951784
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I accidentaly removed meta.platforms entirely instead of setting it to platforms.all which disabled the build...

(cherry picked from commit 8fd6ce402133658e8315fd6bda078989ee53248f)
---
 .../instant-messengers/telegram/telegram-desktop/default.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 946e67234c24..b8e530545b76 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -227,6 +227,7 @@ stdenv.mkDerivation rec {
       the MTProto secure protocol.
     '';
     license = licenses.gpl3Only;
+    platforms = platforms.all;
     homepage = "https://desktop.telegram.org/";
     changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${version}";
     maintainers = with maintainers; [ nickcao ];
