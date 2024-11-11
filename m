From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-qt: fix caps lock warning
Date: Mon, 11 Nov 2024 20:26:58 +0000
Message-ID: <355267.patch.7fae9ae3c2a8@nixpkgs.nixlore.dev>
In-Reply-To: <355267@nixpkgs.nixlore.dev>
References: <355267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355267/commits/7fae9ae3c2a8a13fdcc158c3da96634ca5129192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following warning on plasma6:
> CapsLockWatcher was compiled without support for unix
> Checking for Caps Lock not possible on unsupported platform: "wayland"
---
 pkgs/tools/security/pinentry/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 7392d39a52f1..6845cb59c785 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -6,6 +6,7 @@
   pkg-config,
   autoreconfHook,
   wrapGAppsHook3,
+  kdePackages,
   libgpg-error,
   libassuan,
   libsForQt5,
@@ -49,6 +50,7 @@ let
       buildInputs = [
         qt6.qtbase
         qt6.qtwayland
+        kdePackages.kguiaddons
       ];
       nativeBuildInputs = [ qt6.wrapQtAppsHook ];
     };
