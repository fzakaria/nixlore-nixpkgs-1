From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkradiant: fix GCC 14 build
Date: Mon, 13 Jan 2025 14:53:59 +0000
Message-ID: <373477.patch.fa5f8ef65760@nixpkgs.nixlore.dev>
In-Reply-To: <373477@nixpkgs.nixlore.dev>
References: <373477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373477/commits/fa5f8ef65760c0d6186ccdbb29e65e5df9659e73
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkradiant/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gtkradiant/package.nix b/pkgs/by-name/gt/gtkradiant/package.nix
index 009c9c416e93..9a7c543b1167 100644
--- a/pkgs/by-name/gt/gtkradiant/package.nix
+++ b/pkgs/by-name/gt/gtkradiant/package.nix
@@ -234,6 +234,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # GCC 14 makes these errors by default
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -Wno-error=implicit-function-declaration -Wno-error=int-conversion";
+
   desktopItems = [
     (makeDesktopItem {
       name = "gtkradiant";
