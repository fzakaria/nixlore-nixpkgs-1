From: "Yaroslav Chvanov" <yaroslav.chvanov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] strawberry: drop PCRE dependency
Date: Thu, 21 Nov 2024 23:43:05 +0000
Message-ID: <358024.patch.6f860d8ef6d6@nixpkgs.nixlore.dev>
In-Reply-To: <358024@nixpkgs.nixlore.dev>
References: <358024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358024/commits/6f860d8ef6d6d67ea4d82fb4458b7d50ab037d78
X-GitHub-Login: staticssleever668
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While strawberry seems to bundle PCRE2 on MacOS and Windows, it doesn't
seem to use it directly.
---
 pkgs/applications/audio/strawberry/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index 94072c6ae69a..bd85eef99f50 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -24,7 +24,6 @@
   ninja,
   nix-update-script,
   p11-kit,
-  pcre,
   pkg-config,
   qtbase,
   qttools,
@@ -71,7 +70,6 @@ stdenv.mkDerivation rec {
       libmtp
       libpthreadstubs
       libtasn1
-      pcre
       qtbase
       sqlite
       taglib
