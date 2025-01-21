From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] localsend: fix autostart
Date: Tue, 21 Jan 2025 11:28:58 +0000
Message-ID: <375505.patch.a65454417e37@nixpkgs.nixlore.dev>
In-Reply-To: <375505@nixpkgs.nixlore.dev>
References: <375505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375505/commits/a65454417e37ba80586ddbe0093374fd8adeae9e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index af1fca2790c8..3b7c25d55682 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -7,7 +7,6 @@
   makeDesktopItem,
   copyDesktopItems,
   nixosTests,
-  pkg-config,
   libayatana-appindicator,
   undmg,
   makeBinaryWrapper,
@@ -36,6 +35,11 @@ let
       pasteboard = "sha256-lJA5OWoAHfxORqWMglKzhsL1IFr9YcdAQP/NVOLYB4o=";
     };
 
+    postPatch = ''
+      substituteInPlace lib/util/native/autostart_helper.dart \
+        --replace-fail 'Exec=''${Platform.resolvedExecutable}' "Exec=localsend_app"
+    '';
+
     nativeBuildInputs = [
       copyDesktopItems
     ];
