From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] nixos/journaldriver: remove with lib;
Date: Tue, 09 Jul 2024 21:02:40 +0000
Message-ID: <325936.patch.7a3a18ab5d51@nixpkgs.nixlore.dev>
In-Reply-To: <325936@nixpkgs.nixlore.dev>
References: <325936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325936/commits/7a3a18ab5d51d50bcb1e2f69bb88b37bec6a2397
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/journaldriver.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
index bb82f8cf30cc..477e49126e04 100644
--- a/nixos/modules/services/logging/journaldriver.nix
+++ b/nixos/modules/services/logging/journaldriver.nix
@@ -11,7 +11,9 @@
 
 { config, lib, pkgs, ...}:
 
-with lib; let cfg = config.services.journaldriver;
+let
+  inherit (lib) mkOption types mkIf;
+  cfg = config.services.journaldriver;
 in {
   options.services.journaldriver = {
     enable = mkOption {
