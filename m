From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] teamspeak{3,_server,6-client}: use teamspeak license
Date: Wed, 29 Jan 2025 13:18:56 +0000
Message-ID: <377748.patch.587717844ebb@nixpkgs.nixlore.dev>
In-Reply-To: <377748@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748/commits/587717844ebb390e6cdf8f644e84fabea23632ce
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/teamspeak/client6.nix  |  6 +---
 .../teamspeak/distribution-permit.txt         | 32 -------------------
 .../instant-messengers/teamspeak/server.nix   |  3 +-
 pkgs/by-name/te/teamspeak3/package.nix        |  7 +---
 4 files changed, 3 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/teamspeak/distribution-permit.txt

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
index 8b8b145ab331..aad5a9954efb 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
@@ -111,11 +111,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "TeamSpeak voice communication tool (beta version)";
     homepage = "https://teamspeak.com/";
-    license = {
-      fullName = "Teamspeak client license";
-      url = "https://www.teamspeak.com/en/privacy-and-terms/";
-      free = false;
-    };
+    license = lib.licenses.teamspeak;
     mainProgram = "TeamSpeak";
     maintainers = with lib.maintainers; [
       gepbird
diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/distribution-permit.txt b/pkgs/applications/networking/instant-messengers/teamspeak/distribution-permit.txt
deleted file mode 100644
index e053d470b316..000000000000
--- a/pkgs/applications/networking/instant-messengers/teamspeak/distribution-permit.txt
+++ /dev/null
@@ -1,32 +0,0 @@
-License issues:
-Date: Mon, 10 Dec 2007 19:55:16 -0500
-From: TeamSpeak Sales <sales@tritoncia.com>
-To: 'Marc Weber' <marco-oweber@gmx.de>
-Subject: RE: teamspeak on nix?
-
-Yes, that would be fine.  As long as you are not renting servers or selling
-TeamSpeak then you are more than welcome to distribute it.
-
-Thank you,
-
-TeamSpeak Sales Team
-________________________________
-e-Mail: sales@tritoncia.com
-TeamSpeak: http://www.TeamSpeak.com
-Account Login: https://sales.TritonCIA.com/users
-
-
-
------Original Message-----
-From: Marc Weber [mailto:marco-oweber@gmx.de]
-Sent: Monday, December 10, 2007 5:03 PM
-To: sales@tritoncia.com
-Subject: teamspeak on nix?
-
-Hello,
-
-nix is very young software distribution system (http://nix.cs.uu.nl/)
-I'd like to ask wether you permit us to add teamspeak (server/ client?)
-
-Sincerly
-Marc Weber (small nix contributor)
diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
index 35139f9c6f66..424be4a2d7d9 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
@@ -72,8 +72,7 @@ stdenv.mkDerivation rec {
     description = "TeamSpeak voice communication server";
     homepage = "https://teamspeak.com/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    # See distribution-permit.txt for a confirmation that nixpkgs is allowed to distribute TeamSpeak.
-    license = licenses.unfreeRedistributable;
+    license = licenses.teamspeak;
     platforms = platforms.linux;
     maintainers = with maintainers; [
       arobyn
diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
index 01e5739b169f..42c4c2c24f03 100644
--- a/pkgs/by-name/te/teamspeak3/package.nix
+++ b/pkgs/by-name/te/teamspeak3/package.nix
@@ -126,12 +126,7 @@ stdenv.mkDerivation rec {
     description = "TeamSpeak voice communication tool";
     homepage = "https://teamspeak.com/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = {
-      # See distribution-permit.txt for a confirmation that nixpkgs is allowed to distribute TeamSpeak.
-      fullName = "Teamspeak client license";
-      url = "https://www.teamspeak.com/en/privacy-and-terms/";
-      free = false;
-    };
+    license = lib.licenses.teamspeak;
     maintainers = with lib.maintainers; [
       lhvwb
       lukegb
