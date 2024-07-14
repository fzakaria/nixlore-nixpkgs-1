From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] ayatana-webmail: 22.12.15 -> 24.5.17
Date: Sun, 14 Jul 2024 20:48:17 +0000
Message-ID: <327204.patch.0be5c5e15f95@nixpkgs.nixlore.dev>
In-Reply-To: <327204@nixpkgs.nixlore.dev>
References: <327204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327204/commits/0be5c5e15f95d8d1b9cf6dc2bc2a2394d5fcea47
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AyatanaIndicators/ayatana-webmail/compare/22.12.15...24.5.17

Python312 fix was landed according to
https://github.com/AyatanaIndicators/ayatana-webmail/issues/38
---
 .../networking/mailreaders/ayatana-webmail/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix b/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix
index 4c8cdab32b7d..fcc5aa838585 100644
--- a/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix
+++ b/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix
@@ -2,7 +2,7 @@
 , fetchFromGitHub
 , gettext
 , gtk3
-, python311Packages
+, python3Packages
 , gdk-pixbuf
 , libnotify
 , glib
@@ -16,19 +16,15 @@
 , libcanberra-gtk3
 }:
 
-let
-  # https://github.com/AyatanaIndicators/ayatana-webmail/issues/38
-  python3Packages = python311Packages;
-in
 python3Packages.buildPythonApplication rec {
   pname = "ayatana-webmail";
-  version = "22.12.15";
+  version = "24.5.17";
 
   src = fetchFromGitHub {
     owner = "AyatanaIndicators";
     repo = "ayatana-webmail";
     rev = version;
-    hash = "sha256-K2jqCWrY1i1wYdZVpjN/3TcVyWariOQQ4slZf6sEPRU=";
+    hash = "sha256-k557FWKGq2MXODVxVzOetC5kkwTNYOoLO8msCOabais=";
   };
   postConfigure = ''
     # Fix fhs paths
