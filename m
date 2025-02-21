From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libgpiod: Enable nix update script
Date: Fri, 21 Feb 2025 01:35:10 +0000
Message-ID: <383809.patch.0900ec79c32b@nixpkgs.nixlore.dev>
In-Reply-To: <383809@nixpkgs.nixlore.dev>
References: <383809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383809/commits/0900ec79c32b007e5aaddbc99f73379cf0a80562
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libgpiod/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libgpiod/package.nix b/pkgs/by-name/li/libgpiod/package.nix
index ee331814890b..d4fdfea373c3 100644
--- a/pkgs/by-name/li/libgpiod/package.nix
+++ b/pkgs/by-name/li/libgpiod/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  gitUpdater,
   autoreconfHook,
   autoconf-archive,
   pkg-config,
@@ -29,6 +30,11 @@ stdenv.mkDerivation rec {
     "--enable-bindings-cxx"
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    allowedVersions = "^[0-9\\.]+$";
+  };
+
   meta = with lib; {
     description = "C library and tools for interacting with the linux GPIO character device";
     longDescription = ''
