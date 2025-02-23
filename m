From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catclock: fix build
Date: Sun, 23 Feb 2025 08:38:04 +0000
Message-ID: <384460.patch.5b3aec88ded1@nixpkgs.nixlore.dev>
In-Reply-To: <384460@nixpkgs.nixlore.dev>
References: <384460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384460/commits/5b3aec88ded1f1fbde14b1f4426a90ab5520bf8b
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catclock/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catclock/package.nix b/pkgs/by-name/ca/catclock/package.nix
index 4d2d81aa282b..54fff59769e6 100644
--- a/pkgs/by-name/ca/catclock/package.nix
+++ b/pkgs/by-name/ca/catclock/package.nix
@@ -26,7 +26,10 @@ stdenv.mkDerivation {
     cp xclock.man $out/share/man/man1/xclock.1
   '';
 
-  makeFlags = [ "DESTINATION=$(out)/bin/" ] ++ lib.optional withAudioTracking "WITH_TEMPO_TRACKER=1";
+  makeFlags = [
+    "DESTINATION=$(out)/bin/"
+    "CFLAGS=-Wno-incompatible-pointer-types"
+  ] ++ lib.optional withAudioTracking "WITH_TEMPO_TRACKER=1";
 
   buildInputs =
     [
