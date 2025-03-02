From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cosmic-settings: add missing dependencies
Date: Sun, 02 Mar 2025 16:33:40 +0000
Message-ID: <386420.patch.3d1c1f6f399b@nixpkgs.nixlore.dev>
In-Reply-To: <386420@nixpkgs.nixlore.dev>
References: <386420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386420/commits/3d1c1f6f399b673eeae09f84d2a019daefa1ee16
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-settings/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index 3b7f44779ca5..9b4ff2145ac0 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -11,6 +11,8 @@
   libinput,
   fontconfig,
   freetype,
+  pipewire,
+  pulseaudio,
   udev,
   util-linux,
   cosmic-randr,
@@ -44,6 +46,8 @@ rustPlatform.buildRustPackage rec {
     just
     libcosmicAppHook'
     pkg-config
+    rustPlatform.bindgenHook
+    util-linux
   ];
 
   buildInputs = [
@@ -51,8 +55,9 @@ rustPlatform.buildRustPackage rec {
     fontconfig
     freetype
     libinput
+    pipewire
+    pulseaudio
     udev
-    util-linux
   ];
 
   dontUseJustBuild = true;
