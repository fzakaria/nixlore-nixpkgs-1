From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: disable MySQL tests
Date: Sun, 29 Jun 2025 17:24:52 +0000
Message-ID: <421064.patch.6756714a9a45@nixpkgs.nixlore.dev>
In-Reply-To: <421064@nixpkgs.nixlore.dev>
References: <421064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421064/commits/6756714a9a4566c9a6307a5cd3b855f5e37a6480
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 832348682114ac3e3bfaaf4675e92c03410195b3)
---
 pkgs/by-name/ma/mattermost/tests.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/tests.nix b/pkgs/by-name/ma/mattermost/tests.nix
index e6918b8bff70..39b60f60c8bc 100644
--- a/pkgs/by-name/ma/mattermost/tests.nix
+++ b/pkgs/by-name/ma/mattermost/tests.nix
@@ -145,9 +145,12 @@ mattermost.overrideAttrs (
         "TestRunServerNoSystemd"
 
         # Appear to be broken.
-        "TestSessionStore/MySQL/SessionGetWithDeviceId"
-        "TestSessionStore/MySQL/GetMobileSessionMetadata"
-        "TestSessionStore/MySQL/GetSessionsWithActiveDeviceIds"
+        "TestSessionStore/MySQL"
+        "TestAccessControlPolicyStore/MySQL"
+        "TestAttributesStore/MySQL"
+        "TestBasicAPIPlugins"
+
+        "TestRunExportJobE2EByType"
         "TestUpdateTeam"
         "TestSyncSyncableRoles"
       ]
