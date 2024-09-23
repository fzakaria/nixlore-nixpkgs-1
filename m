From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] msmtp: 1.8.25 -> 1.8.26
Date: Mon, 23 Sep 2024 00:16:39 +0000
Message-ID: <343831.patch.bb8884d3b7a2@nixpkgs.nixlore.dev>
In-Reply-To: <343831@nixpkgs.nixlore.dev>
References: <343831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343831/commits/bb8884d3b7a2e525c818a2f537774aa5f4edb677
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://marlam.de/msmtp/news/msmtp-1-8-26
---
 pkgs/applications/networking/msmtp/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 41de81d54ca4..d2291cc1e922 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -26,13 +26,13 @@
 let
   inherit (lib) getBin getExe optionals;
 
-  version = "1.8.25";
+  version = "1.8.26";
 
   src = fetchFromGitHub {
     owner = "marlam";
     repo = "msmtp";
     rev = "msmtp-${version}";
-    hash = "sha256-UZKUpF/ZwYPM2rPDudL1O8e8LguKJh9sTcJRT3vgsf4=";
+    hash = "sha256-MV3fzjjyr7qZw/BbKgsSObX+cxDDivI+0ZlulrPFiWM=";
   };
 
   meta = with lib; {
@@ -118,6 +118,7 @@ let
         fix."$MSMTP" = [ "msmtp" ];
         fake.external = [ "ping" ]
           ++ optionals (!withSystemd) [ "systemd-cat" ];
+        keep.source = [ "~/.msmtpqrc" ];
       };
 
       msmtp-queue = {
