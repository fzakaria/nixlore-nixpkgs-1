From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clash-meta: reinit at 1.8.1
Date: Sat, 02 Dec 2023 12:50:20 +0000
Message-ID: <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
In-Reply-To: <271658@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658/commits/c1ddba9c47b781d6f6e4346e9a6cc9c5e7d55c09
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/clash-verge/default.nix |  4 ++--
 pkgs/by-name/cl/clash-meta/package.nix              | 13 +++++++++++++
 pkgs/by-name/mi/mihomo/package.nix                  |  2 +-
 pkgs/top-level/aliases.nix                          |  1 -
 4 files changed, 16 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/cl/clash-meta/package.nix

diff --git a/pkgs/applications/networking/clash-verge/default.nix b/pkgs/applications/networking/clash-verge/default.nix
index 043c6f0087ac..f83583283d4f 100644
--- a/pkgs/applications/networking/clash-verge/default.nix
+++ b/pkgs/applications/networking/clash-verge/default.nix
@@ -4,7 +4,7 @@
 , dpkg
 , wrapGAppsHook
 , autoPatchelfHook
-, mihomo
+, clash-meta
 , openssl
 , webkitgtk
 , udev
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    ln -s ${lib.getExe mihomo} $out/bin/clash-meta
+    ln -s ${lib.getExe clash-meta} $out/bin/clash-meta
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/cl/clash-meta/package.nix b/pkgs/by-name/cl/clash-meta/package.nix
new file mode 100644
index 000000000000..552a8729e861
--- /dev/null
+++ b/pkgs/by-name/cl/clash-meta/package.nix
@@ -0,0 +1,13 @@
+{ mihomo }:
+
+mihomo.overrideAttrs (finalAttrs: previousAttrs: {
+  pname = "clash-meta";
+
+  postInstall = ''
+    mv $out/bin/${previousAttrs.meta.mainProgram} $out/bin/${finalAttrs.meta.mainProgram}
+  '';
+
+  meta = previousAttrs.meta // {
+    mainProgram = "clash-meta";
+  };
+})
diff --git a/pkgs/by-name/mi/mihomo/package.nix b/pkgs/by-name/mi/mihomo/package.nix
index 1942a3a8e090..ed3f521b6328 100644
--- a/pkgs/by-name/mi/mihomo/package.nix
+++ b/pkgs/by-name/mi/mihomo/package.nix
@@ -32,7 +32,7 @@ buildGoModule rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "A rule-based tunnel in Go, formerly clash-meta";
+    description = "A rule-based tunnel in Go";
     homepage = "https://github.com/MetaCubeX/mihomo";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ oluceps ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ce481e547f0f..3131f15f9720 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -168,7 +168,6 @@ mapAliases ({
   crispyDoom = crispy-doom; # Added 2023-05-01
   cryptowatch-desktop = throw "Cryptowatch Desktop was sunset on September 30th 2023 and has been removed from nixpkgs"; # Added 2023-12-22
   clash = throw "'clash' has been removed, upstream gone. Consider using 'mihomo' instead."; # added 2023-11-10
-  clash-meta = throw "'clash-meta' has been renamed to 'mihomo'"; # added 2023-12-02
   clasp = clingo; # added 2022-12-22
   claws-mail-gtk3 = claws-mail; # Added 2021-07-10
   clucene_core_1 = throw "'clucene_core_1' has been renamed to/replaced by 'clucene_core'"; # Added 2023-12-09
