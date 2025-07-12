From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: enable hairpinning in flannel config
Date: Sat, 12 Jul 2025 13:13:32 +0000
Message-ID: <424585.patch.72cc5aa6f238@nixpkgs.nixlore.dev>
In-Reply-To: <424585@nixpkgs.nixlore.dev>
References: <424585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424585/commits/72cc5aa6f238ab300ee10fd8ab48a108c32e97c3
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/flannel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
index 7bbb55ba0724..cc1cc0b9574a 100644
--- a/nixos/modules/services/cluster/kubernetes/flannel.nix
+++ b/nixos/modules/services/cluster/kubernetes/flannel.nix
@@ -41,6 +41,7 @@ in
           cniVersion = "0.3.1";
           delegate = {
             isDefaultGateway = true;
+            hairpinMode = true;
             bridge = "mynet";
           };
         }
