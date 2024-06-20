From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appstream: fix cross compilation
Date: Thu, 20 Jun 2024 22:19:35 +0000
Message-ID: <321357.patch.e2051347b4bf@nixpkgs.nixlore.dev>
In-Reply-To: <321357@nixpkgs.nixlore.dev>
References: <321357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321357/commits/e2051347b4bf0cf3c046172d4de268051392ee36
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appstream itself is required on buildPlatform for appstreamcli

Reference: https://github.com/ximion/appstream/commit/79bf322768990b28c29a9d907edcca52ff48e0b8
---
 pkgs/development/libraries/appstream/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index b2b1e40576ea..213c49357c91 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , meson
 , mesonEmulatorHook
+, appstream
 , ninja
 , pkg-config
 , cmake
@@ -80,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     gperf
   ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
+    appstream
   ];
 
   buildInputs = [
