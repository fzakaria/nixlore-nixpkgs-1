From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] d-spy: Fix updateScript
Date: Sun, 04 Feb 2024 18:06:08 +0000
Message-ID: <286333.patch.d75c8f827eb3@nixpkgs.nixlore.dev>
In-Reply-To: <286333@nixpkgs.nixlore.dev>
References: <286333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286333/commits/d75c8f827eb3c67b0118328ca23219d14a61d82c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd versions are unstable per https://gitlab.gnome.org/GNOME/d-spy/-/blob/main/NEWS.

(cherry picked from commit d55016ef58be0fb82b536486680f64ff5176a088)
---
 pkgs/development/tools/misc/d-spy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/d-spy/default.nix b/pkgs/development/tools/misc/d-spy/default.nix
index 0c5ebe9afe6f..2d2ca20c0bc4 100644
--- a/pkgs/development/tools/misc/d-spy/default.nix
+++ b/pkgs/development/tools/misc/d-spy/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "d-spy";
+      versionPolicy = "odd-unstable";
     };
   };
 
