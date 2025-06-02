From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-lib: 1.2.13 -> 1.2.14
Date: Mon, 02 Jun 2025 06:05:49 +0000
Message-ID: <413143.patch.ec0d7f60e250@nixpkgs.nixlore.dev>
In-Reply-To: <413143@nixpkgs.nixlore.dev>
References: <413143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413143/commits/ec0d7f60e250b31e42e1bdb1200b18c91784ff88
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.alsa-project.org/wiki/Changes_v1.2.13_v1.2.14
---
 pkgs/by-name/al/alsa-lib/package.nix | 29 +++++++++-------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index aa7fa40daba8..9615879f81f3 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -9,31 +9,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alsa-lib";
-  version = "1.2.13";
+  version = "1.2.14";
 
   src = fetchurl {
     url = "mirror://alsa/lib/alsa-lib-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-jE/zdVPL6JYY4Yfkx3n3GpuyqLJ7kfh+1AmHzJIz2PY=";
+    hash = "sha256-vpyIoLNgQ2fddBZ6K3VKNeFC9nApKuR6L97yei7pejI=";
   };
 
-  patches =
-    [
-      # Add a "libs" field to the syntax recognized in the /etc/asound.conf file.
-      # The nixos modules for pulseaudio, jack, and pipewire are leveraging this
-      # "libs" field to declare locations for both native and 32bit plugins, in
-      # order to support apps with 32bit sound running on x86_64 architecture.
-      ./alsa-plugin-conf-multilib.patch
-    ]
-    ++ lib.optional (stdenv.hostPlatform.useLLVM or false)
-      # Fixes version script under LLVM, should be fixed in the next update.
-      # Check if "pkgsLLVM.alsa-lib" builds on next version bump and remove this
-      # if it succeeds.
-      (
-        fetchurl {
-          url = "https://github.com/alsa-project/alsa-lib/commit/76edab4e595bd5f3f4c636cccc8d7976d3c519d6.patch";
-          hash = "sha256-WCOXfe0/PPZRMXdNa29Jn28S2r0PQ7iTsabsxZVSwnk=";
-        }
-      );
+  patches = [
+    # Add a "libs" field to the syntax recognized in the /etc/asound.conf file.
+    # The nixos modules for pulseaudio, jack, and pipewire are leveraging this
+    # "libs" field to declare locations for both native and 32bit plugins, in
+    # order to support apps with 32bit sound running on x86_64 architecture.
+    ./alsa-plugin-conf-multilib.patch
+  ];
 
   enableParallelBuilding = true;
 
