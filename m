From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] playerctl: fix on darwin
Date: Fri, 28 Mar 2025 01:00:02 +0000
Message-ID: <393877.patch.3b37a00451c6@nixpkgs.nixlore.dev>
In-Reply-To: <393877@nixpkgs.nixlore.dev>
References: <393877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393877/commits/3b37a00451c6f029d64ffe16d81268a456d56d57
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Darwin does not use systemd, users must start a D-Bus session
bus (presumably with launchd) and ensure `/etc/machine-id` has been
generated.
---
 pkgs/by-name/pl/playerctl/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/playerctl/package.nix b/pkgs/by-name/pl/playerctl/package.nix
index e4a4b10d1e6d..2f2e15edae13 100644
--- a/pkgs/by-name/pl/playerctl/package.nix
+++ b/pkgs/by-name/pl/playerctl/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-OiGKUnsKX0ihDRceZoNkcZcEAnz17h2j2QUOSVcxQEY=";
   };
 
+  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace playerctl/meson.build \
+      --replace-fail 'link_args' '# link_args'
+  '';
+
   nativeBuildInputs =
     [
       docbook_xsl
@@ -51,7 +56,6 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl3;
     platforms = platforms.unix;
     maintainers = with maintainers; [ puffnfresh ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "playerctl";
   };
 }
