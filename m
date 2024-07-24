From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mbrola-voices: temporarily revert version to avoid rebuild
Date: Wed, 24 Jul 2024 13:11:05 +0000
Message-ID: <329650.patch.1eb161a6428e@nixpkgs.nixlore.dev>
In-Reply-To: <329650@nixpkgs.nixlore.dev>
References: <329650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329650/commits/1eb161a6428e6ddf2e1f0ca3c4cb591586247d9c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now mbrola won't rebuild by default.
---
 pkgs/applications/audio/mbrola/voices.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mbrola/voices.nix b/pkgs/applications/audio/mbrola/voices.nix
index e31bb57d034e..79d0910252f4 100644
--- a/pkgs/applications/audio/mbrola/voices.nix
+++ b/pkgs/applications/audio/mbrola/voices.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "mbrola-voices";
-  version = "0-unstable-2020-03-30";
+  version = "3.3"; # FIXME: revert this line on staging*
 
   src = fetchFromGitHub {
     owner = "numediart";
