From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] nixos/syslog-ng: remove with lib;
Date: Tue, 09 Jul 2024 21:02:47 +0000
Message-ID: <325936.patch.dd88a4a10502@nixpkgs.nixlore.dev>
In-Reply-To: <325936@nixpkgs.nixlore.dev>
References: <325936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325936/commits/dd88a4a105025ce40df54b7e3df09829a7842e89
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/syslog-ng.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/syslog-ng.nix b/nixos/modules/services/logging/syslog-ng.nix
index 14e18d3f0eef..b54d6ec7a934 100644
--- a/nixos/modules/services/logging/syslog-ng.nix
+++ b/nixos/modules/services/logging/syslog-ng.nix
@@ -1,9 +1,9 @@
 { config, pkgs, lib, ... }:
 
-with lib;
-
 let
 
+  inherit (lib) concatStringsSep mkRemovedOptionModule mkOption types mkPackageOption mkIf;
+
   cfg = config.services.syslog-ng;
 
   syslogngConfig = pkgs.writeText "syslog-ng.conf" ''
