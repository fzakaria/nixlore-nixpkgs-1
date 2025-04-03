From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dispad: drop
Date: Thu, 03 Apr 2025 20:26:32 +0000
Message-ID: <395847.patch.5e7c1b535905@nixpkgs.nixlore.dev>
In-Reply-To: <395847@nixpkgs.nixlore.dev>
References: <395847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395847/commits/5e7c1b53590529ae770ce6538aba498c32459cb6
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dispad/package.nix | 35 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/di/dispad/package.nix

diff --git a/pkgs/by-name/di/dispad/package.nix b/pkgs/by-name/di/dispad/package.nix
deleted file mode 100644
index c74e108ded06..000000000000
--- a/pkgs/by-name/di/dispad/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libX11,
-  libXi,
-  libconfuse,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dispad";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "BlueDragonX";
-    repo = "dispad";
-    rev = "v${version}";
-    hash = "sha256-PtwvaNtnCm3Y+6vlxPDc21RyIA2v3vkMOHpoGFxNFng=";
-  };
-
-  buildInputs = [
-    libX11
-    libXi
-    libconfuse
-  ];
-
-  meta = with lib; {
-    description = "Small daemon for disabling trackpads while typing";
-    homepage = "https://github.com/BlueDragonX/dispad";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ zimbatm ];
-    platforms = platforms.linux;
-    mainProgram = "dispad";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3d57844709e6..ebad76789d55 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -509,6 +509,7 @@ mapAliases {
   dibbler = throw "dibbler was removed because it is not maintained anymore"; # Added 2024-05-14
   dillong = throw "'dillong' has been removed, as upstream is abandoned since 2021-12-13. Use either 'dillo' or 'dillo-plus'. The latter integrates features from dillong."; # Added 2024-10-07
   diskonaut = throw "'diskonaut' was removed due to lack of upstream maintenance"; # Added 2025-01-25
+  dispad = throw "dispad has been remove because it doesn't compile and has been unmaintained since 2014"; # Added 2025-04-25
   dleyna-core = dleyna; # Added 2025-04-19
   dleyna-connector-dbus = dleyna; # Added 2025-04-19
   dleyna-renderer = dleyna; # Added 2025-04-19
