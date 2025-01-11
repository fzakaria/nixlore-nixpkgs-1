From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: pin Boost 1.86
Date: Sat, 11 Jan 2025 14:36:29 +0000
Message-ID: <372944.patch.73936470d038@nixpkgs.nixlore.dev>
In-Reply-To: <372944@nixpkgs.nixlore.dev>
References: <372944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372944/commits/73936470d038985ca1e852783e1e8f6b5dceabfd
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/uhd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index c69de023e25f..b6860396b0d3 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -6,7 +6,8 @@
   cmake,
   pkg-config,
   # See https://files.ettus.com/manual_archive/v3.15.0.0/html/page_build_guide.html for dependencies explanations
-  boost,
+  # Pin Boost 1.86 due to use of boost::asio::io_service.
+  boost186,
   ncurses,
   enableCApi ? true,
   enablePythonApi ? true,
@@ -162,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     finalAttrs.pythonPath
     ++ [
-      boost
+      boost186
       libusb1
     ]
     ++ optionals (enableExamples) [
