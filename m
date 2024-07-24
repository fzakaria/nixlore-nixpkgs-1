From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine64Packages{stable,staging,unstable}.minimal: enable MinGW on Darwin
Date: Wed, 24 Jul 2024 04:52:48 +0000
Message-ID: <329577.patch.e90fae6a96f7@nixpkgs.nixlore.dev>
In-Reply-To: <329577@nixpkgs.nixlore.dev>
References: <329577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329577/commits/e90fae6a96f77cb88ec3ff10e0e1eb80e081fee7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin can’t build Wine without using MinGW. Rather than have Wine’s minimal packages be disabled, enable it just for Darwin.
---
 pkgs/applications/emulators/wine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 69706dcfd720..2c73ab48ad71 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -35,7 +35,7 @@
   vulkanSupport ? false,
   sdlSupport ? false,
   usbSupport ? false,
-  mingwSupport ? false,
+  mingwSupport ? stdenv.isDarwin,
   waylandSupport ? false,
   x11Support ? false,
   embedInstallers ? false, # The Mono and Gecko MSI installers
