From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aegisub: drop attribute without version suffix
Date: Mon, 13 Jan 2025 13:44:23 +0000
Message-ID: <373451.patch.84d15ed549b4@nixpkgs.nixlore.dev>
In-Reply-To: <373451@nixpkgs.nixlore.dev>
References: <373451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373451/commits/84d15ed549b44146240841483a251f988daf8167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegisub/package.nix | 6 +++---
 pkgs/top-level/all-packages.nix     | 1 -
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 3aede1eb5fde..476fdacd9185 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -28,7 +28,7 @@
   python3,
   stdenv,
   wrapGAppsHook3,
-  wxGTK,
+  wxGTK32,
   zlib,
   # Boolean guard flags
   alsaSupport ? stdenv.hostPlatform.isLinux,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     python3
-    wxGTK
+    wxGTK32
     wrapGAppsHook3
   ];
 
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libass
     libuchardet
-    wxGTK
+    wxGTK32
     zlib
   ]
   ++ lib.optionals alsaSupport [ alsa-lib ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 770d6c409fab..10940f34ce4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -924,7 +924,6 @@ with pkgs;
 
   aegisub = callPackage ../by-name/ae/aegisub/package.nix ({
     luajit = luajit.override { enable52Compat = true; };
-    wxGTK = wxGTK32;
   } // (config.aegisub or {}));
 
   acme-client = callPackage ../tools/networking/acme-client {
