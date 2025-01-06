From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: fix state directory mode
Date: Mon, 06 Jan 2025 01:10:52 +0000
Message-ID: <371315.patch.8e44bd9c6668@nixpkgs.nixlore.dev>
In-Reply-To: <371315@nixpkgs.nixlore.dev>
References: <371315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371315/commits/8e44bd9c6668e9f69593acfae351b24ee25baff7
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
