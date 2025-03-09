From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11idle: drop
Date: Sun, 09 Mar 2025 23:45:35 +0000
Message-ID: <388568.patch.58cf82fd2a4d@nixpkgs.nixlore.dev>
In-Reply-To: <388568@nixpkgs.nixlore.dev>
References: <388568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388568/commits/58cf82fd2a4d0f20cb953f9f1201a291f25f30c7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x11idle/package.nix | 43 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/x1/x11idle/package.nix

diff --git a/pkgs/by-name/x1/x11idle/package.nix b/pkgs/by-name/x1/x11idle/package.nix
deleted file mode 100644
index 3bafab5b6a48..000000000000
--- a/pkgs/by-name/x1/x11idle/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libXScrnSaver,
-  libX11,
-}:
-
-stdenv.mkDerivation rec {
-  version = "9.2.4";
-  pname = "x11idle-org";
-
-  src = fetchurl {
-    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${version}/contrib/scripts/x11idle.c";
-    sha256 = "0fc5g57xd6bmghyl214gcff0ni3idv33i3gkr339kgn1mdjljv5g";
-  };
-
-  buildInputs = [
-    libXScrnSaver
-    libX11
-  ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    gcc -lXss -lX11 $src -o $out/bin/x11idle
-  '';
-
-  meta = with lib; {
-    description = ''
-      Compute consecutive idle time for current X11 session with millisecond resolution
-    '';
-    longDescription = ''
-      Idle time passes when the user does not act, i.e. when the user doesn't move the mouse or use the keyboard.
-    '';
-    homepage = "https://orgmode.org/";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.swflint ];
-    mainProgram = "x11idle";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 07c6c8fe5a02..d930a0712fba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1630,6 +1630,7 @@ mapAliases {
 
   ### X ###
 
+  x11idle = throw "'x11idle' has been removed as the upstream is no longer available. Please see 'xprintidle' as an alternative"; # Added 2025-03-10
   x509-limbo = throw "'x509-limbo' has been removed from nixpkgs"; # Added 2024-10-22
   xarchive = throw "'xarchive' has been removed due to lack of maintenance upstream. Consider using 'file-roller' instead"; # Added 2024-10-19
   xbmc-retroarch-advanced-launchers = throw "'xbmc-retroarch-advanced-launchers' has been renamed to/replaced by 'kodi-retroarch-advanced-launchers'"; # Converted to throw 2024-10-17
