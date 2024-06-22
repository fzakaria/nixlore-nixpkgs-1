From: "Jonas Juselius" <jonas.juselius@oceanbox.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: fix service reload to restart
Date: Sat, 22 Jun 2024 06:03:05 +0000
Message-ID: <321673.patch.cfed9707a557@nixpkgs.nixlore.dev>
In-Reply-To: <321673@nixpkgs.nixlore.dev>
References: <321673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321673/commits/cfed9707a557f391b6d1e26ed9ab2bcc808b7e2b
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 89bbedf4d040..01760ffbc72d 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -261,7 +261,7 @@ in {
           name = "service-account";
           CN = "system:service-account-signer";
           action = ''
-            systemctl reload \
+            systemctl restart \
               kube-apiserver.service \
               kube-controller-manager.service
           '';
