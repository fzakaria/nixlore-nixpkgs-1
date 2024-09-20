From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Disable hackneyed on Darwin
Date: Fri, 20 Sep 2024 21:05:02 +0000
Message-ID: <343353.patch.cf0b2709af10@nixpkgs.nixlore.dev>
In-Reply-To: <343353@nixpkgs.nixlore.dev>
References: <343353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343353/commits/cf0b2709af1065fda0f77c7914bdf3ed6450aee0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/hackneyed/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/icons/hackneyed/default.nix b/pkgs/data/icons/hackneyed/default.nix
index e1934337e0a3..d7a10d9fa053 100644
--- a/pkgs/data/icons/hackneyed/default.nix
+++ b/pkgs/data/icons/hackneyed/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenvNoCC, fetchFromGitLab, imagemagick, inkscape, xcursorgen }:
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  imagemagick,
+  inkscape,
+  xcursorgen,
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "hackneyed";
@@ -42,5 +49,6 @@ stdenvNoCC.mkDerivation rec {
     platforms = platforms.all;
     license = licenses.mit;
     maintainers = with maintainers; [ somasis ];
+    broken = stdenvNoCC.isDarwin;
   };
 }
