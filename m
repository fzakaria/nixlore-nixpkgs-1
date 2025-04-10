From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ayatana-indicator-datetime: Add lomiri indicator test to passthru.tests
Date: Thu, 10 Apr 2025 21:00:12 +0000
Message-ID: <397807.patch.0a334ecd0885@nixpkgs.nixlore.dev>
In-Reply-To: <397807@nixpkgs.nixlore.dev>
References: <397807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397807/commits/0a334ecd08856a137111081423c549014f635f51
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-indicator-datetime/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index 1caaab62108e..c9e5f682879f 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -137,7 +137,8 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     tests = {
-      inherit (nixosTests) ayatana-indicators;
+      startup = nixosTests.ayatana-indicators;
+      lomiri = nixosTests.lomiri.desktop-ayatana-indicator-datetime;
     };
     updateScript = gitUpdater { };
   };
