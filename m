From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] pshs: format with `nixfmt-rfc-style`
Date: Thu, 11 Jul 2024 23:20:57 +0000
Message-ID: <326402.patch.f5b70e5d819c@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/f5b70e5d819cf5b9e8909ce1c1804187b6a3d517
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshs/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
index e7715881541a..35a7cf78cfc9 100644
--- a/pkgs/by-name/ps/pshs/package.nix
+++ b/pkgs/by-name/ps/pshs/package.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, libevent, file, qrencode, miniupnpc }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libevent,
+  file,
+  qrencode,
+  miniupnpc,
+}:
 
 stdenv.mkDerivation rec {
   pname = "pshs";
@@ -11,8 +21,16 @@ stdenv.mkDerivation rec {
     sha256 = "1j8j4r0vsmp6226q6jdgf9bzhx3qk7vdliwaw7f8kcsrkndkg6p4";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ libevent file qrencode miniupnpc ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    libevent
+    file
+    qrencode
+    miniupnpc
+  ];
 
   # SSL requires libevent at 2.1 with ssl support
   configureFlags = [ "--disable-ssl" ];
