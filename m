From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] nixos/netbird: fix state directory mode
Date: Mon, 06 Jan 2025 09:16:56 +0000
Message-ID: <371369.patch.af76d3d5690e@nixpkgs.nixlore.dev>
In-Reply-To: <371369@nixpkgs.nixlore.dev>
References: <371369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371369/commits/af76d3d5690e51bd2e4248c85f980d4251b5a3ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e44bd9c6668e9f69593acfae351b24ee25baff7)
---
 nixos/modules/services/networking/netbird/management.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
index 4ebaa60ecb05..f05adb671e99 100644
--- a/nixos/modules/services/networking/netbird/management.nix
+++ b/nixos/modules/services/networking/netbird/management.nix
@@ -425,6 +425,8 @@ in
           "netbird-mgmt"
           "netbird-mgmt/data"
         ];
+        StateDirectoryMode = "0750";
+        RuntimeDirectoryMode = "0750";
         WorkingDirectory = stateDir;
 
         # hardening
