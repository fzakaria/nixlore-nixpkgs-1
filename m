From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdeltachat: pin libdeltachat at 1.155.6
Date: Wed, 14 May 2025 01:12:22 +0000
Message-ID: <406901.patch.6d6e907dbc46@nixpkgs.nixlore.dev>
In-Reply-To: <406901@nixpkgs.nixlore.dev>
References: <406901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406901/commits/6d6e907dbc4618f5fff2d9c746710aebdb78ff4e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise kdeltachat fails to build with

    /build/source/message.cpp: In member function 'void DcMessage::setFile(QString)':
    /build/source/message.cpp:93:12: error: 'dc_msg_set_file' was not declared in this scope; did you mean 'dc_msg_get_file'?
       93 |     return dc_msg_set_file(m_message, utf8File.constData(), NULL);
          |            ^~~~~~~~~~~~~~~
          |            dc_msg_get_file
---
 .../instant-messengers/kdeltachat/default.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix b/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
index f84eb379fec8..6584d64e94ba 100644
--- a/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkDerivation,
+  fetchFromGitHub,
   fetchFromSourcehut,
   cmake,
   extra-cmake-modules,
@@ -11,8 +12,25 @@
   qtimageformats,
   qtmultimedia,
   qtwebengine,
+  rustPlatform,
 }:
 
+let
+  libdeltachat' = libdeltachat.overrideAttrs rec {
+    version = "1.155.6";
+    src = fetchFromGitHub {
+      owner = "chatmail";
+      repo = "core";
+      tag = "v${version}";
+      hash = "sha256-d7EmmyLSJjFIZM1j6LP8f4WnXiptNTAqOdJD/oPL02Y=";
+    };
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      pname = "deltachat-core-rust";
+      inherit version src;
+      hash = "sha256-E01aEzNi06LQntrlA+342a8Nl5API6v7HbdmuKpfajs=";
+    };
+  };
+in
 mkDerivation {
   pname = "kdeltachat";
   version = "unstable-2024-01-14";
@@ -32,7 +50,7 @@ mkDerivation {
 
   buildInputs = [
     kirigami2
-    libdeltachat
+    libdeltachat'
     qtimageformats
     qtmultimedia
     qtwebengine
