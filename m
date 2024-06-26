From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Wed, 26 Jun 2024 13:20:47 +0000
Message-ID: <322641.patch.7771f2cfc4cb@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641/commits/7771f2cfc4cb8dfea9a754ad6fba5c9cf36f92be
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current beta of Xcode 16.0, xcodebuild -version fails when piped to
head. I think this is because head closes xcodebuild’s stdout after the first
line, which xcodebuild does not like.
---
 pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
index f1ac578f26ef..14bdbe21fe9b 100644
--- a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
+++ b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     ln -s "${xcodeBaseDir}/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs"
 
     # Check if we have the xcodebuild version that we want
-    currVer=$($out/bin/xcodebuild -version | head -n1)
+    currVer=$($out/bin/xcodebuild -version | head -n1 || true)
     ${if allowHigher then ''
     if [ -z "$(printf '%s\n' "${version}" "$currVer" | sort -V | head -n1)""" != "${version}" ]
     '' else ''
