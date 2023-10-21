From: "netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink: fix build
Date: Sat, 21 Oct 2023 21:46:17 +0000
Message-ID: <262616.patch.cfb2f32de3e8@nixpkgs.nixlore.dev>
In-Reply-To: <262616@nixpkgs.nixlore.dev>
References: <262616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262616/commits/cfb2f32de3e8e1fa3074bee840584f8def41bd2f
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package blink was not able to build, because it has an unused result
and a setting that unused results should be treated as errors. This
commit removes this setting so that unused results are treated as
warnings instead, so that it can build now.
---
 pkgs/applications/emulators/blink/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/emulators/blink/default.nix b/pkgs/applications/emulators/blink/default.nix
index e522546078cf..ba631f9b4554 100644
--- a/pkgs/applications/emulators/blink/default.nix
+++ b/pkgs/applications/emulators/blink/default.nix
@@ -15,6 +15,13 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   checkTarget = "test";
 
+  # it currently has a unused result, so we need to remove the setting
+  # that unused results are treated as errors instead of warnings
+  preBuild = ''
+    substituteInPlace blink/builtin.h \
+      --replace '#pragma GCC diagnostic error "-Wunused-result"' ""
+  '';
+
   meta = {
     description = "Tiniest x86-64-linux emulator";
     longDescription = ''
