From: "Derry Tutt" <82726593+everypizza1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_psi-plus:_1.5.1653_=E2=86=92_1.5.2072?=
Date: Tue, 18 Mar 2025 05:13:48 +0000
Message-ID: <390857.patch.79d05b0beb31@nixpkgs.nixlore.dev>
In-Reply-To: <390857@nixpkgs.nixlore.dev>
References: <390857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390857/commits/79d05b0beb318d527ea962b48b9d188efb6b43b7
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: โทสฺตัล <toastal@posteo.net>
---
 .../instant-messengers/psi-plus/default.nix         | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 6cef9d8a9c63..95d847a77b9f 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -16,6 +16,7 @@
   libgcrypt,
   libgpg-error,
   usrsctp,
+  qtkeychain,
 
   chatType ? "basic", # See the assertion below for available options
   qtwebkit,
@@ -23,13 +24,13 @@
 
   enablePlugins ? true,
   html-tidy,
+  http-parser,
   libotr,
-  libsignal-protocol-c,
+  libomemo-c,
 
   # Voice messages
   voiceMessagesSupport ? true,
   gst_all_1,
-
   enablePsiMedia ? false,
   pkg-config,
 }:
@@ -44,13 +45,13 @@ assert enablePsiMedia -> enablePlugins;
 
 mkDerivation rec {
   pname = "psi-plus";
-  version = "1.5.1653";
 
+  version = "1.5.2072";
   src = fetchFromGitHub {
     owner = "psi-plus";
     repo = "psi-plus-snapshots";
     rev = version;
-    sha256 = "sha256-9WT2S6ZgIsrHoEAvlWUB078gzCdrPylvSjkkogU5tsU=";
+    sha256 = "sha256-RlZwMBWjhCTEEV08UHbf8NvuqmuihXwR1aA/vMmD1BM=";
   };
 
   cmakeFlags = [
@@ -82,6 +83,7 @@ mkDerivation rec {
       libgcrypt
       libgpg-error
       usrsctp
+      qtkeychain
     ]
     ++ lib.optionals voiceMessagesSupport [
       gst_all_1.gst-plugins-base
@@ -89,8 +91,9 @@ mkDerivation rec {
     ]
     ++ lib.optionals enablePlugins [
       html-tidy
+      http-parser
       libotr
-      libsignal-protocol-c
+      libomemo-c
     ]
     ++ lib.optionals (chatType == "webkit") [
       qtwebkit
