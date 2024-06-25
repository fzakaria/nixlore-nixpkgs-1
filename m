From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/buildbot-master: allow merging extraConfig and extraImports
Date: Tue, 25 Jun 2024 18:09:01 +0000
Message-ID: <322469.patch.f579c189a761@nixpkgs.nixlore.dev>
In-Reply-To: <322469@nixpkgs.nixlore.dev>
References: <322469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322469/commits/f579c189a761139aacb2ca34d8a2d655046a0cfd
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow multiple definitions to be concatenated together with a new line.
---
 .../services/continuous-integration/buildbot/master.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index 300e4e72a01e..50fca196678d 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -93,13 +93,13 @@ in {
       };
 
       extraConfig = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.lines;
         description = "Extra configuration to append to master.cfg";
         default = "c['buildbotNetUsageData'] = None";
       };
 
       extraImports = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.lines;
         description = "Extra python imports to prepend to master.cfg";
         default = "";
         example = "from buildbot.process.project import Project";
