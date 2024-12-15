From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-fortisslvpn: fix cross builds
Date: Sun, 15 Dec 2024 10:02:57 +0000
Message-ID: <365329.patch.c1c8c32b22d0@nixpkgs.nixlore.dev>
In-Reply-To: <365329@nixpkgs.nixlore.dev>
References: <365329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365329/commits/c1c8c32b22d0e4de612f4582a5dd51d4447f5929
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Jenny <michael.jenny@projekt-und-partner.de>
---
 pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
index 7e927c650cdd..e9c86cbeb27a 100644
--- a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
+++ b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
@@ -37,11 +37,14 @@ stdenv.mkDerivation rec {
     ./support-ppp-2.5.0.patch
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
     gettext
     pkg-config
     file
+    glib
   ];
 
   buildInputs = [
