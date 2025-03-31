From: "Jappie3" <jasper22034@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: don't set RUST_LOG in systemd service
Date: Mon, 31 Mar 2025 17:36:11 +0000
Message-ID: <394964.patch.b40d9c82c1d2@nixpkgs.nixlore.dev>
In-Reply-To: <394964@nixpkgs.nixlore.dev>
References: <394964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394964/commits/b40d9c82c1d206de3322241431db2eaf84dbcc3f
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting RUST_LOG in the systemd service means that the
serverSettings.log_level option is pretty much useless, as RUST_LOG
takes precedence
---
 nixos/modules/services/security/kanidm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 3fd252086518..4f1fd4ebb1f5 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -907,7 +907,6 @@ in
           TemporaryFileSystem = "/:ro";
         }
       ];
-      environment.RUST_LOG = "info";
     };
 
     systemd.services.kanidm-unixd = mkIf cfg.enablePam {
