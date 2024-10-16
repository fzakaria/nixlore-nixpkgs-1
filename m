From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: fix libjansson and cursor issues
Date: Wed, 16 Oct 2024 10:46:40 +0000
Message-ID: <349003.patch.0f920a3375cf@nixpkgs.nixlore.dev>
In-Reply-To: <349003@nixpkgs.nixlore.dev>
References: <349003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349003/commits/0f920a3375cfaa8692485f3213c1408ac1862017
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following warning:
ntlm_auth: /home/reloner/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/4gcggjvzrbywi92r66p6l15hckxng2q0-samba-4.20.1/lib/samba/libcommon-auth-private-samba.so)
The reason why this issue is happening is because the Lutris FHS that you are running doesn't install jansson as a dependency. By default the WoW entry tries to prioritize the System's libraries and if it doesn't find something, it will fallback to the Lutris runtime. Since the runtime version is really old, you'll see that error.

This commit also fixes cursor issues caused by xorg in WoW.

(cherry picked from commit 8931ed76ab2df36af598295d071b8a9db2c3a7f4)
---
 pkgs/applications/misc/lutris/fhsenv.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index 2281fe764570..9d2b43a6985b 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -11,6 +11,7 @@ let
   xorgDeps = pkgs: with pkgs.xorg; [
     libX11 libXrender libXrandr libxcb libXmu libpthreadstubs libXext libXdmcp
     libXxf86vm libXinerama libSM libXv libXaw libXi libXcursor libXcomposite
+    libXfixes libXtst libXScrnSaver libICE libXt
   ];
   gstreamerDeps = pkgs: with pkgs.gst_all_1; [
     gstreamer
@@ -35,6 +36,9 @@ in buildFHSEnv {
     # Adventure Game Studio
     allegro dumb
 
+    # Battle.net
+    jansson
+
     # Curl
     libnghttp2
 
