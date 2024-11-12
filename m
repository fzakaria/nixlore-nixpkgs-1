From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprsunset: 0-unstable-2024-10-08 -> 0.1.0
Date: Tue, 12 Nov 2024 14:10:41 +0000
Message-ID: <355440.patch.cb68e8591c66@nixpkgs.nixlore.dev>
In-Reply-To: <355440@nixpkgs.nixlore.dev>
References: <355440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355440/commits/cb68e8591c669452ab10e918665a8efbdd60b3dc
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprsunset/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hyprsunset/package.nix b/pkgs/by-name/hy/hyprsunset/package.nix
index a1b70a67bf5d..83931b1e337e 100644
--- a/pkgs/by-name/hy/hyprsunset/package.nix
+++ b/pkgs/by-name/hy/hyprsunset/package.nix
@@ -10,16 +10,16 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyprsunset";
-  version = "0-unstable-2024-10-08";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprsunset";
-    rev = "f535c1894d71d7639d19b52f5b72e1ac840c2512";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-SVkcePzX9PAlWsPSGBaxiNFCouiQmGOezhMo0+zhDIQ=";
   };
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = unstableGitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
