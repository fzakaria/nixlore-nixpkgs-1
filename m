From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: fix syntax error causing patches to not be applied
Date: Tue, 06 May 2025 18:35:05 +0000
Message-ID: <404707.patch.6ffbc805c4d3@nixpkgs.nixlore.dev>
In-Reply-To: <404707@nixpkgs.nixlore.dev>
References: <404707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404707/commits/6ffbc805c4d33cce975b3dfcb544f865c67fc671
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in e948371e72144f586c0a0bf5b484343f212a0169.

(cherry picked from commit 9a35e88613124de6ec97337779ab16f9da0739de)
---
 pkgs/applications/networking/browsers/librewolf/librewolf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
index 7806f7e9f9a2..f6bb47b35959 100644
--- a/pkgs/applications/networking/browsers/librewolf/librewolf.nix
+++ b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
@@ -16,7 +16,7 @@ rec {
 
   extraPostPatch = ''
     while read patch_name; do
-      if [ "$patch_name" -neq "patches/macos-import-vector.patch"]; then
+      if [ "$patch_name" != "patches/macos-import-vector.patch" ]; then
         echo "applying LibreWolf patch: $patch_name"
         patch -p1 < ${source}/$patch_name
       else
