From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kemai: support wayland --no-g
Date: Sun, 15 Oct 2023 18:49:40 +0000
Message-ID: <261258.patch.d0914cd5305e@nixpkgs.nixlore.dev>
In-Reply-To: <261258@nixpkgs.nixlore.dev>
References: <261258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261258/commits/d0914cd5305eec9788db51e560186965800558c9
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kemai/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
index 1e358299f5fd..c83ad1016adb 100644
--- a/pkgs/applications/misc/kemai/default.nix
+++ b/pkgs/applications/misc/kemai/default.nix
@@ -8,6 +8,7 @@
 , qtconnectivity
 , qttools
 , qtlanguageserver
+, qtwayland
 , wrapQtAppsHook
 , libXScrnSaver
 , nix-update-script
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     magic-enum
     spdlog
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;
   cmakeFlags = [ "-DUSE_CONAN=OFF" ];
   patches = [ ./000-cmake-disable-conan.diff ];
 
