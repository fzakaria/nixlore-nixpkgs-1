From: "JJ Brown" <jj.brown@oracle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Manually patching build for other modules
Date: Wed, 30 Apr 2025 20:59:24 +0000
Message-ID: <403154.patch.aa1a78eaa3df@nixpkgs.nixlore.dev>
In-Reply-To: <403154@nixpkgs.nixlore.dev>
References: <403154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403154/commits/aa1a78eaa3df386995ccd71ee43d296d8e6c7dcb
X-GitHub-Login: JJatOracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mx-puppet-discord/node-composition.nix | 1 +
 pkgs/tools/security/onlykey/onlykey.nix             | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/servers/mx-puppet-discord/node-composition.nix b/pkgs/servers/mx-puppet-discord/node-composition.nix
index bea673390a92..749ef18fc7ae 100644
--- a/pkgs/servers/mx-puppet-discord/node-composition.nix
+++ b/pkgs/servers/mx-puppet-discord/node-composition.nix
@@ -13,6 +13,7 @@ let
     inherit (pkgs)
       stdenv
       lib
+      python2
       runCommand
       writeTextFile
       writeShellScript
diff --git a/pkgs/tools/security/onlykey/onlykey.nix b/pkgs/tools/security/onlykey/onlykey.nix
index c0c0d8eaead8..edaf974f5c50 100644
--- a/pkgs/tools/security/onlykey/onlykey.nix
+++ b/pkgs/tools/security/onlykey/onlykey.nix
@@ -13,6 +13,7 @@ let
     inherit (pkgs)
       stdenv
       lib
+      python2
       runCommand
       writeTextFile
       writeShellScript
