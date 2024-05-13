From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] libmbim: remove unused systemd dependency
Date: Mon, 13 May 2024 16:27:16 +0000
Message-ID: <311409.patch.234502f34803@nixpkgs.nixlore.dev>
In-Reply-To: <311409@nixpkgs.nixlore.dev>
References: <311409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311409/commits/234502f34803c2630d97a55c2d5b98b1108192fc
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally a dependency on udev, from back when libmbim used
udev rather than directly interacting with sysfs.  It was converted
from udev to systemd in 005c3cffc15c ("libmbim: 1.16.2 -> 1.18.0"),
presumably just because at the time udev was considered to be a
deprecated alias for systemd, because the libmbim source code from
that time doesn't mention systemd.  Nowadays, neither udev or systemd
is mentioned in the libmbim source code, except that it installs some
udev rules of its own.
---
 pkgs/development/libraries/libmbim/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
index 8ceb1b3b03bf..dfb1c93bb6fb 100644
--- a/pkgs/development/libraries/libmbim/default.nix
+++ b/pkgs/development/libraries/libmbim/default.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    systemd
     bash-completion
     bash
   ];
