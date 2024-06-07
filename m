From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auditbeat7,filebeat7,heartbeat7,metricbeat7,packetbeat7: fix meta merging
Date: Fri, 07 Jun 2024 04:59:45 +0000
Message-ID: <317911.patch.6045800d929d@nixpkgs.nixlore.dev>
In-Reply-To: <317911@nixpkgs.nixlore.dev>
References: <317911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317911/commits/6045800d929dbcbe6da0e4d71e0b5ac3c8ae5ae2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a set merge, most of the meta was lost, including the license and
platform information. Change to deep merge to preserve the attributes.

(cherry picked from commit 4ba83903acc56f09409ca50ebe1ab6170713f094)
---
 pkgs/misc/logging/beats/7.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index 5d0629d1fb69..70c1e26a49d6 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub, elk7Version, buildGoModule, libpcap, nixosTests, systemd, config }:
 
-let beat = package: extraArgs: buildGoModule (rec {
+let beat = package: extraArgs: buildGoModule (lib.attrsets.recursiveUpdate (rec {
   pname = package;
   version = elk7Version;
 
@@ -21,7 +21,7 @@ let beat = package: extraArgs: buildGoModule (rec {
     maintainers = with maintainers; [ fadenb basvandijk dfithian ];
     platforms = platforms.linux;
   };
-} // extraArgs);
+}) extraArgs);
 in
 rec {
   auditbeat7 = beat "auditbeat" { meta.description = "Lightweight shipper for audit data"; };
