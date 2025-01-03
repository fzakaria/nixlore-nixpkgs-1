From: "Komo" <afiqquraisyzulkarnain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openutau: Replace `cp` with `install`
Date: Fri, 03 Jan 2025 01:44:15 +0000
Message-ID: <370443.patch.92d35b6997a4@nixpkgs.nixlore.dev>
In-Reply-To: <370443@nixpkgs.nixlore.dev>
References: <370443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370443/commits/92d35b6997a41b1a49efc95a8853b03bb3bdcf62
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/openutau/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
index de369f322a7a..c426b9885e5c 100644
--- a/pkgs/applications/audio/openutau/default.nix
+++ b/pkgs/applications/audio/openutau/default.nix
@@ -79,7 +79,7 @@ buildDotnetModule rec {
       cp runtimes/${runtime}/native/libworldline${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/OpenUtau/
     '';
     shouldInstallDesktopItem = lib.optionalString stdenv.hostPlatform.isLinux ''
-      cp Logo/openutau.svg $out/share/icons/hicolor/scalable/apps
+      install -Dm655 -t $out/share/icons/hicolor/scalable/apps Logo/openutau.svg 
     '';
     in ''
       ${shouldInstallResampler}
