From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayatana-webmail: fix runtime by using Python 3.11
Date: Thu, 11 Jul 2024 11:10:49 +0000
Message-ID: <326285.patch.d1b9f91d139d@nixpkgs.nixlore.dev>
In-Reply-To: <326285@nixpkgs.nixlore.dev>
References: <326285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326285/commits/d1b9f91d139d87c23e2bdf65b913ac919a0d0a76
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/ayatana-webmail/default.nix      | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix b/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix
index 8adb3acfe407..4c8cdab32b7d 100644
--- a/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix
+++ b/pkgs/applications/networking/mailreaders/ayatana-webmail/default.nix
@@ -2,7 +2,7 @@
 , fetchFromGitHub
 , gettext
 , gtk3
-, python3Packages
+, python311Packages
 , gdk-pixbuf
 , libnotify
 , glib
@@ -16,6 +16,10 @@
 , libcanberra-gtk3
 }:
 
+let
+  # https://github.com/AyatanaIndicators/ayatana-webmail/issues/38
+  python3Packages = python311Packages;
+in
 python3Packages.buildPythonApplication rec {
   pname = "ayatana-webmail";
   version = "22.12.15";
