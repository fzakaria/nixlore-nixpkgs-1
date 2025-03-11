From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ut1999: fix starting a multiplayer game
Date: Tue, 11 Mar 2025 20:23:31 +0000
Message-ID: <389068.patch.2a8fe43e4de4@nixpkgs.nixlore.dev>
In-Reply-To: <389068@nixpkgs.nixlore.dev>
References: <389068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389068/commits/2a8fe43e4de45aa0f706867f26669206b842c30e
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has this fixed in the next release, but that is not out yet.

Thus this fix allows multiplayer games until then.
---
 pkgs/by-name/ut/ut1999/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
index 3301ac5668ec..53d8a9fa88a8 100644
--- a/pkgs/by-name/ut/ut1999/package.nix
+++ b/pkgs/by-name/ut/ut1999/package.nix
@@ -166,6 +166,17 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
+  # This can be removed with version 469e as that contains this file already
+  # Workaround for bug https://github.com/OldUnreal/UnrealTournamentPatches/issues/1578
+  # that prevented starting or joining a multi player game
+  missing-file = fetchurl {
+    url = "https://gist.github.com/dwt/733d620fbbfd5c49da88683aef60d889/raw/73b271ef019412cf1be5ce1966842ef63a18ba39/de.u";
+    hash = "sha256-M14imMl35KUT0tG8dgB+DBoXve/1saVL7hPNgUFo1hY=";
+  };
+  postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    cp ${finalAttrs.missing-file} $out/Applications/UnrealTournament.app/Contents/MacOS/System/de.u
+  '';
+
   # Bring in game's .so files into lookup. Otherwise game fails to start
   # as: `Object not found: Class Render.Render`
   appendRunpaths = [
