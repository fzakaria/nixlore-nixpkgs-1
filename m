From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncApps.recognize: delete 6.1.1 with eol nc28 and add 9.0.0 for nc31
Date: Mon, 03 Feb 2025 14:26:57 +0000
Message-ID: <379109.patch.12e168a1e43c@nixpkgs.nixlore.dev>
In-Reply-To: <379109@nixpkgs.nixlore.dev>
References: <379109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379109/commits/12e168a1e43c7dd879f9219e4c83d8fdd49aa775
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 5bd84a21c4e3..140d9b00a4d5 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -31,13 +31,6 @@ let
       appHash = "sha256-qR4SrTHFAc4YWiZAsL94XcH4VZqYtkRLa0y+NdiFZus=";
       modelHash = "sha256-M/j5wVOBLR7xMVJQWDUWAzLajRUBYEzHSNBsRSBUgfM=";
     };
-    "28" = {
-      # Once this version is no longer supported, we can remove the getAppValue replacements below
-      # The getAppValueString stuff will need to remain
-      version = "6.1.1";
-      appHash = "sha256-pQy262t2kZ7SzciFclgU7BxYc1oSy5B8ycmE/Hq5FyY=";
-      modelHash = "sha256-hJB+1s1UHkw4n4yHeHHD5tNn7fcZNniDnjpyNkc9d3w=";
-    };
   };
   currentVersionInfo = latestVersionForNc.${ncVersion};
 in
@@ -90,8 +83,6 @@ stdenv.mkDerivation rec {
       --replace-quiet "\$this->settingsService->getSetting('node_binary')" "'${lib.getExe nodejs}'" \
       --replace-quiet "\$this->config->getAppValueString('node_binary', '""')" "'${lib.getExe nodejs}'" \
       --replace-quiet "\$this->config->getAppValueString('node_binary')" "'${lib.getExe nodejs}'" \
-      --replace-quiet "\$this->config->getAppValue('node_binary', '""')" "'${lib.getExe nodejs}'" \
-      --replace-quiet "\$this->config->getAppValue('node_binary')" "'${lib.getExe nodejs}'"
     test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -eq 0
 
 
