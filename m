From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fusuma: hardcode pname
Date: Mon, 02 Jun 2025 15:17:18 +0000
Message-ID: <413258.patch.1d75ca798267@nixpkgs.nixlore.dev>
In-Reply-To: <413258@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258/commits/1d75ca798267bc5f034fad818aae8a6f3dfbb716
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fusuma/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fusuma/package.nix b/pkgs/by-name/fu/fusuma/package.nix
index 99af50ed92be..447661880c25 100644
--- a/pkgs/by-name/fu/fusuma/package.nix
+++ b/pkgs/by-name/fu/fusuma/package.nix
@@ -7,7 +7,7 @@
   libinput,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "fusuma";
   gemdir = ./.;
   exes = [ "fusuma" ];
@@ -24,7 +24,7 @@ bundlerApp rec {
       }
   '';
 
-  passthru.updateScript = bundlerUpdateScript pname;
+  passthru.updateScript = bundlerUpdateScript "fusuma";
 
   meta = {
     description = "Multitouch gestures with libinput driver on X11, Linux";
