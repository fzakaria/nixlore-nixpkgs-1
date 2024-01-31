From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] foot: don't pass -fno-plt
Date: Wed, 31 Jan 2024 17:57:34 +0000
Message-ID: <285325.patch.f95bdd47da5a@nixpkgs.nixlore.dev>
In-Reply-To: <285325@nixpkgs.nixlore.dev>
References: <285325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285325/commits/f95bdd47da5a0d452e8d67d861257ae57af9d45d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently not beneficial to performance after all:
https://codeberg.org/dnkl/foot/commit/fb32d339a7ec61682e097d464a50c97766525f1b
---
 pkgs/applications/terminal-emulators/foot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
index 0ea8f52be4ac..f123450c50c3 100644
--- a/pkgs/applications/terminal-emulators/foot/default.nix
+++ b/pkgs/applications/terminal-emulators/foot/default.nix
@@ -135,7 +135,7 @@ stdenv.mkDerivation {
   # https://codeberg.org/dnkl/foot/src/branch/master/INSTALL.md#release-build
   CFLAGS =
     if !doPgo
-    then "-O3 -fno-plt"
+    then "-O3"
     else pgoCflags;
 
   # ar with gcc plugins for lto objects
