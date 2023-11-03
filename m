From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] networkd-dispatcher: don't patch conf file path
Date: Fri, 03 Nov 2023 23:03:27 +0000
Message-ID: <265348.patch.2256f11410db@nixpkgs.nixlore.dev>
In-Reply-To: <265348@nixpkgs.nixlore.dev>
References: <265348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265348/commits/2256f11410db8cc57226948b61aaaf542659e0e6
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The empty conf file in the store isn't useful since it cannot be
modified. On NixOS, the /etc/conf.d/network-dispatcher file will be
missing, which is okay because the service file doesn't require it. On
non-NixOS systems, this change allows the environment vars to be
configured more easily.
---
 pkgs/by-name/ne/networkd-dispatcher/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkd-dispatcher/package.nix b/pkgs/by-name/ne/networkd-dispatcher/package.nix
index 3caadb67caf3..11b0e3171916 100644
--- a/pkgs/by-name/ne/networkd-dispatcher/package.nix
+++ b/pkgs/by-name/ne/networkd-dispatcher/package.nix
@@ -35,8 +35,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # Fix paths in systemd unit file
     substituteInPlace networkd-dispatcher.service \
-      --replace "/usr/bin/networkd-dispatcher" "$out/bin/networkd-dispatcher" \
-      --replace "/etc/conf.d" "$out/etc/conf.d"
+      --replace "/usr/bin/networkd-dispatcher" "$out/bin/networkd-dispatcher"
     # Remove conditions on existing rules path
     sed -i '/ConditionPathExistsGlob/g' networkd-dispatcher.service
   '';
