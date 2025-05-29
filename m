From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: disable more tests
Date: Thu, 29 May 2025 08:11:26 +0000
Message-ID: <412002.patch.6242132c4615@nixpkgs.nixlore.dev>
In-Reply-To: <412002@nixpkgs.nixlore.dev>
References: <412002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412002/commits/6242132c4615d4424b49bd2fa31fa723303b8f32
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These appear broken in the sandbox.
---
 pkgs/by-name/ma/mattermost/tests.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/mattermost/tests.nix b/pkgs/by-name/ma/mattermost/tests.nix
index 84452edb54ba..e6918b8bff70 100644
--- a/pkgs/by-name/ma/mattermost/tests.nix
+++ b/pkgs/by-name/ma/mattermost/tests.nix
@@ -140,6 +140,10 @@ mattermost.overrideAttrs (
         "TestElasticSearchIndexerJobIsEnabled"
         "TestElasticSearchIndexerPending"
 
+        # Broken in the sandbox.
+        "TestVersion"
+        "TestRunServerNoSystemd"
+
         # Appear to be broken.
         "TestSessionStore/MySQL/SessionGetWithDeviceId"
         "TestSessionStore/MySQL/GetMobileSessionMetadata"
