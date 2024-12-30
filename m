From: "kleifgch" <81602214+kleifgch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewalld: Add NetworkManager as dependency
Date: Mon, 30 Dec 2024 16:17:51 +0000
Message-ID: <369440.patch.e3815acaad58@nixpkgs.nixlore.dev>
In-Reply-To: <369440@nixpkgs.nixlore.dev>
References: <369440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369440/commits/e3815acaad5855b470234fa1f7eff17a51164720
X-GitHub-Login: kleifgch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for firewalld to interact with NetworkManager via libnm
and PyGObject.
---
 pkgs/by-name/fi/firewalld/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 0e10e14b03be..5461ce0629df 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -12,6 +12,7 @@
 , libnotify
 , libxml2
 , libxslt
+, networkmanager
 , networkmanagerapplet
 , pkg-config
 , python3
@@ -79,6 +80,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals withGui [
     gtk3
     libnotify
+    networkmanager
     pythonPath
   ];
 
