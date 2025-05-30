From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: use the default PostgreSQL version when the service is not enabled
Date: Fri, 30 May 2025 16:15:14 +0000
Message-ID: <412399.patch.299a832d82c3@nixpkgs.nixlore.dev>
In-Reply-To: <412399@nixpkgs.nixlore.dev>
References: <412399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412399/commits/299a832d82c39e362858bda1c918972a956d6986
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change, the GitLab module was at the same time:

- hardcoding the PostgreSQL version to 14 when the service is not enabled
  locally,
- asserting that the PostgreSQL version is >= 16.

This made it impossible to configure a GitLab instance with a non-local
PostgreSQL server.

This change switches the default version to the current default version in
nixpkgs. At the time of this change, this means PostgerSQL 17, which fulfills
the requirement from GitLab to use PostgeSQL >= 16.
---
 nixos/modules/services/misc/gitlab.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 09dafdda600a..650b06779112 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -19,10 +19,7 @@ let
   git = cfg.packages.gitaly.git;
 
   postgresqlPackage =
-    if config.services.postgresql.enable then
-      config.services.postgresql.package
-    else
-      pkgs.postgresql_14;
+    if config.services.postgresql.enable then config.services.postgresql.package else pkgs.postgresql;
 
   gitlabSocket = "${cfg.statePath}/tmp/sockets/gitlab.socket";
   gitalySocket = "${cfg.statePath}/tmp/sockets/gitaly.socket";
