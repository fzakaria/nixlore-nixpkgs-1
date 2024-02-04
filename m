From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] libshumate: Fix updateScript
Date: Sun, 04 Feb 2024 18:06:09 +0000
Message-ID: <286333.patch.0a1521203890@nixpkgs.nixlore.dev>
In-Reply-To: <286333@nixpkgs.nixlore.dev>
References: <286333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286333/commits/0a152120389092e3868b645a5b211b8ee2b4ec37
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We of course should prefer stable release when there is one.

(cherry picked from commit 59e8ff163aa992ee40962c2e15433ec68011b9df)
---
 pkgs/development/libraries/libshumate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libshumate/default.nix b/pkgs/development/libraries/libshumate/default.nix
index a7a9eda44f2f..30ee9803126e 100644
--- a/pkgs/development/libraries/libshumate/default.nix
+++ b/pkgs/development/libraries/libshumate/default.nix
@@ -79,7 +79,6 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
-      versionPolicy = "none";
     };
   };
 
