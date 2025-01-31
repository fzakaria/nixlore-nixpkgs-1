From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-filters: Fix cross compilation
Date: Fri, 31 Jan 2025 15:34:50 +0000
Message-ID: <378297.patch.e342803c2204@nixpkgs.nixlore.dev>
In-Reply-To: <378297@nixpkgs.nixlore.dev>
References: <378297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378297/commits/e342803c2204bd5c7ca29bee30d53f26312565ac
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/filters.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
index 86792c456244..ec10c8af68c6 100644
--- a/pkgs/misc/cups/filters.nix
+++ b/pkgs/misc/cups/filters.nix
@@ -29,6 +29,7 @@
   stdenv,
   which,
   withAvahi ? true,
+  glib,
 }:
 
 (
@@ -61,10 +62,14 @@
         hash = "sha256-bLOl64bdeZ10JLcQ7GbU+VffJu3Lzo0ves7O7GQIOWY=";
       };
 
+      strictDeps = true;
+
       nativeBuildInputs = [
-        pkg-config
-        makeWrapper
         autoreconfHook
+        cups
+        glib
+        makeWrapper
+        pkg-config
       ];
 
       buildInputs = [
