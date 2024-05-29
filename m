From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/sftpgo: change type of dataDir option to path
Date: Wed, 29 May 2024 12:50:08 +0000
Message-ID: <315619.patch.3a66bd1dc716@nixpkgs.nixlore.dev>
In-Reply-To: <315619@nixpkgs.nixlore.dev>
References: <315619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315619/commits/3a66bd1dc716393a5c1531ac1efa7d80f7ed4825
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dataDir options describes a path, so it should be an option of type
path.
---
 nixos/modules/services/web-apps/sftpgo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
index ace3cf5a9b1b..5b442300a503 100644
--- a/nixos/modules/services/web-apps/sftpgo.nix
+++ b/nixos/modules/services/web-apps/sftpgo.nix
@@ -35,7 +35,7 @@ in
     };
 
     dataDir = mkOption {
-      type = types.str;
+      type = types.path;
       default = "/var/lib/sftpgo";
       description = ''
         The directory where SFTPGo stores its data files.
