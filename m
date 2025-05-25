From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gqrx: add darwin bundle
Date: Sun, 25 May 2025 12:30:03 +0000
Message-ID: <410781.patch.705205e2fa35@nixpkgs.nixlore.dev>
In-Reply-To: <410781@nixpkgs.nixlore.dev>
References: <410781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410781/commits/705205e2fa353f101c5eb22766439fb75b6a52e1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gqrx/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/gqrx/default.nix b/pkgs/applications/radio/gqrx/default.nix
index 2bb626cc324a..8b2610cf88b6 100644
--- a/pkgs/applications/radio/gqrx/default.nix
+++ b/pkgs/applications/radio/gqrx/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   cmake,
+  desktopToDarwinBundle,
   pkg-config,
   qtbase,
   qtsvg,
@@ -45,7 +46,8 @@ gnuradioMinimal.pkgs.mkDerivation rec {
     pkg-config
     wrapQtAppsHook
     wrapGAppsHook3
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+
   buildInputs =
     [
       gnuradioMinimal.unwrapped.logLib
