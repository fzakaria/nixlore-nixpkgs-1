From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cava: add versionCheckHook
Date: Thu, 24 Oct 2024 02:50:41 +0000
Message-ID: <350822.patch.5279cea7a780@nixpkgs.nixlore.dev>
In-Reply-To: <350822@nixpkgs.nixlore.dev>
References: <350822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350822/commits/5279cea7a780133b349a3dd50ea4086578888c34
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index 864db4fc62ac..7f09e13c9d17 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -15,6 +15,7 @@
   pkgconf,
   portaudio,
   SDL2,
+  versionCheckHook,
   withSDL2 ? false,
   withPipewire ? stdenv.hostPlatform.isLinux,
 }:
@@ -56,7 +57,10 @@ stdenv.mkDerivation rec {
     autoreconfHook
     autoconf-archive
     pkgconf
+    versionCheckHook
   ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-v";
 
   preAutoreconf = ''
     echo ${version} > version
