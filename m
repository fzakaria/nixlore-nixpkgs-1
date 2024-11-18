From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plex-desktop: add libdrm to FHS environment
Date: Mon, 18 Nov 2024 22:59:27 +0000
Message-ID: <357108.patch.f75933378e0b@nixpkgs.nixlore.dev>
In-Reply-To: <357108@nixpkgs.nixlore.dev>
References: <357108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357108/commits/f75933378e0b3a0bfbe791a9c71f030546ea8220
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index aa79d6040db4..52d98ec47fbc 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -14,6 +14,7 @@
   libGL,
   libapparmor,
   libbsd,
+  libdrm,
   libedit,
   libffi_3_3,
   libgcrypt,
@@ -122,7 +123,10 @@ let
 in
 buildFHSEnv {
   inherit pname version meta;
-  targetPkgs = pkgs: [ xkeyboard_config ];
+  targetPkgs = pkgs: [
+    libdrm
+    xkeyboard_config
+  ];
 
   extraInstallCommands = ''
     mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
