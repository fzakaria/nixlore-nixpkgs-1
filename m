From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] cups: add update script
Date: Sat, 12 Dec 2026 15:19:41 +0000
Message-ID: <601400.patch.1b7c8fa0cb77@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/1b7c8fa0cb775233ad0316f3e50320fd34df898e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151941.4ZubEPyRTFzDiTmKkF50tucJ9nHXC86QFYt91z__SRU@z>

---
 pkgs/by-name/cu/cups/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 79712d97ccab..a570a279ab0b 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -22,6 +22,7 @@
   libpaper ? null,
   coreutils,
   nixosTests,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -185,6 +186,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://openprinting.github.io/cups/";
     description = "Standards-based printing system for UNIX";
