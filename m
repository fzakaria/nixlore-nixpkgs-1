From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: revert suspicious commit from bad actor
Date: Sat, 30 Mar 2024 00:35:08 +0000
Message-ID: <300122.patch.224a9a47b14d@nixpkgs.nixlore.dev>
In-Reply-To: <300122@nixpkgs.nixlore.dev>
References: <300122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300122/commits/224a9a47b14de0c9683e43f5f1847467116f968a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up to the downgrade to version older than 5.6.x made in #300028 (also known as CVE-2024-3094).
A suspicious commit made by the same actor has been spotted in libarchive.
Reverting the change seems to be acceptable.
---
 pkgs/development/libraries/libarchive/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index d58ba0bc5c5c..07c578096aa2 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -44,6 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/libarchive/libarchive/commit/3bd918d92f8c34ba12de9c6604d96f9e262a59fc.patch";
       hash = "sha256-RM3xFM6S2DkM5DJ0kAba8eLzEXuY5/7AaU06maHJ6rM=";
     })
+    (fetchpatch {
+      name = "revert-suspicious-commit-from-known-bad-actor.patch";
+      url = "https://github.com/libarchive/libarchive/commit/e37efc16c8665f405182dd77eb1bbb32376f5484.patch";
+      hash = "sha256-sjj0J7jkKr7+sRdww3awDOHsL8vlNs/cG5FVLSPIEWc=";
+      revert = true;
+    })
   ];
 
   outputs = [ "out" "lib" "dev" ];
