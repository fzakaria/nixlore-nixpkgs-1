From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtwebengine: replace targetPlatform with hostPlatform
Date: Mon, 13 Nov 2023 20:22:50 +0000
Message-ID: <267292.patch.91ac57c627e3@nixpkgs.nixlore.dev>
In-Reply-To: <267292@nixpkgs.nixlore.dev>
References: <267292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267292/commits/91ac57c627e3e0f0e446d06d42bb9c9a9e09733e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv.targetPlatform really shouldn't be used by software that
doesn't generate or manipulate binaries.

I did a mass-replacement in
https://github.com/NixOS/nixpkgs/pull/267229 and it affected eval
for only two packages; one of them is qt6-qtwebengine, but it is
affected only on Darwin.  So I am breaking this out into a separate
PR.
---
 pkgs/development/libraries/qt-6/modules/qtwebengine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 8670fba6bb2a..ad3434051210 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -196,7 +196,7 @@ qtModule {
   ] ++ lib.optionals enableProprietaryCodecs [
     "-DQT_FEATURE_webengine_proprietary_codecs=ON"
   ] ++ lib.optionals stdenv.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.targetPlatform.darwinSdkVersion}"
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinSdkVersion}"
   ];
 
   propagatedBuildInputs = [
