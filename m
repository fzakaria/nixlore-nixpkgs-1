From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.mediascanner2: Pin Boost to 1.86
Date: Mon, 20 Jan 2025 19:23:19 +0000
Message-ID: <375365.patch.e67b6f076848@nixpkgs.nixlore.dev>
In-Reply-To: <375365@nixpkgs.nixlore.dev>
References: <375365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375365/commits/e67b6f076848e338ba3da98f08e44360945f7548
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/services/mediascanner2/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/mediascanner2/default.nix b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
index 3a1fbe01221a..0401e42ca78a 100644
--- a/pkgs/desktops/lomiri/services/mediascanner2/default.nix
+++ b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
@@ -4,7 +4,9 @@
   fetchFromGitLab,
   gitUpdater,
   testers,
-  boost,
+  # dbus-cpp not compatible with Boost 1.87
+  # https://gitlab.com/ubports/development/core/lib-cpp/dbus-cpp/-/issues/8
+  boost186,
   cmake,
   cmake-extras,
   dbus,
@@ -58,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      boost
+      boost186
       cmake-extras
       dbus
       dbus-cpp
