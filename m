From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shticker-book-unwritten: fix fhsenv version
Date: Tue, 26 Nov 2024 20:42:09 +0000
Message-ID: <359405.patch.12fbc1e31f1f@nixpkgs.nixlore.dev>
In-Reply-To: <359405@nixpkgs.nixlore.dev>
References: <359405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359405/commits/12fbc1e31f1f9d7f69859dc1516192f78e050660
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shticker-book-unwritten/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shticker-book-unwritten/package.nix b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
index 9edefc940346..cab24d8917c8 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten/package.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
@@ -4,7 +4,8 @@ let
   shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix { };
 
 in buildFHSEnv {
-  name = "shticker_book_unwritten";
+  pname = "shticker_book_unwritten";
+  inherit (shticker-book-unwritten-unwrapped) version;
   targetPkgs = pkgs: with pkgs; [
       alsa-lib
       libglvnd
