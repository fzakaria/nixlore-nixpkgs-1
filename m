From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] grafana: fix build
Date: Sat, 21 Sep 2024 04:29:10 +0000
Message-ID: <343421.patch.1859c5139d2c@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421/commits/1859c5139d2ca10d7d10ea8b51e6be4e8a6a44b3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grafana 11.2 doesn't work with Go 1.23, so revert to 1.22. This can be
undone once we upgrade to a version containing
https://github.com/grafana/grafana/pull/92055, presumably grafana 11.3.
---
 pkgs/servers/monitoring/grafana/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 89b7cec1023d..26f365463bcb 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, removeReferencesTo
+{ lib, stdenv, buildGo122Module, fetchFromGitHub, removeReferencesTo
 , tzdata, wire
 , yarn, nodejs, python3, cacert
 , jq, moreutils
@@ -6,7 +6,8 @@
 , faketty
 }:
 
-buildGoModule rec {
+# TODO: Go back to using buildGoModule when upgrading to grafana 11.3.
+buildGo122Module rec {
   pname = "grafana";
   version = "11.2.1";
 
