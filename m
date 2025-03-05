From: "Cole Faust" <colecfaust@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: Allow overriding privateTmp
Date: Wed, 05 Mar 2025 05:34:22 +0000
Message-ID: <387186.patch.9858b625f354@nixpkgs.nixlore.dev>
In-Reply-To: <387186@nixpkgs.nixlore.dev>
References: <387186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387186/commits/9858b625f354c02fa91b9318dc37efdafc9b7b79
X-GitHub-Login: Colecf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some programs use /tmp to communicate, and steam having a private tmp
causes issues with that. Allow disabling privateTmp in an override.

Things that rely on /tmp:
  - PROTON_DUMP_DEBUG_COMMANDS dumps files to /tmp, where they can't
    be retrieved because steam-run gets a different /tmp
  - I'm not sure why this is, but in my testing, running tasklist
    through proton + cmd.exe would only show running steam games
    when privateTmp was false. I wanted this to get the windows
    pid of a steam game for attaching to it with Textractor.
  - Communication between teamspeak/arma 3 as reported in
    https://github.com/NixOS/nixpkgs/issues/381923
---
 pkgs/by-name/st/steam/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index a5ee7aa7e88b..5301e0071f2b 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -10,11 +10,12 @@
   extraBwrapArgs ? [ ], # extra arguments to pass to bubblewrap (real default is at usage site)
   extraArgs ? "", # arguments to always pass to steam
   extraEnv ? { }, # Environment variables to pass to Steam
+  privateTmp ? true, # if the steam bubblewrap should isolate /tmp
 }:
 let
   steamEnv = { name, runScript, passthru ? {}, meta ? {} }:
   buildFHSEnv {
-    inherit name runScript passthru meta;
+    inherit name runScript passthru meta privateTmp;
 
     multiArch = true;
     includeClosures = true;
@@ -105,8 +106,6 @@ let
       ${extraProfile}
     '';
 
-    privateTmp = true;
-
     inherit extraPreBwrapCmds;
 
     extraBwrapArgs = [
