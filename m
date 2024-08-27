From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/56] nixos/services.kubernetes.kubelet: fmt
Date: Tue, 27 Aug 2024 19:58:19 +0000
Message-ID: <337780.patch.7c33b1ff3104@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/7c33b1ff3104c1f1a95eb528a611d73d980fe8d6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 6a7506096d27..d9b1a77c2cdf 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -367,7 +367,9 @@ in
                         --kubeconfig=${kubeconfig} \
                         ${lib.optionalString (cfg.nodeIp != null) "--node-ip=${cfg.nodeIp}"} \
                         --pod-infra-container-image=pause \
-                        ${lib.optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"} \
+                        ${
+                          lib.optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"
+                        } \
                         ${lib.optionalString (taints != "") "--register-with-taints=${taints}"} \
                         --root-dir=${top.dataDir} \
                         ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
