From: =?utf-8?q?May_M=C3=A1rquez?= <31743217+mmarquez76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix k3s.service crash on multi-node clusters with suggested config
Date: Sun, 16 Mar 2025 02:05:55 +0000
Message-ID: <390275.patch.f00badc853d1@nixpkgs.nixlore.dev>
In-Reply-To: <390275@nixpkgs.nixlore.dev>
References: <390275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390275/commits/f00badc853d1c6adfec07d121fe2b16874f438aa
X-GitHub-Login: mmarquez76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/docs/USAGE.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
index 326118e1712a..5c9601eb9110 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
@@ -21,7 +21,6 @@
 ```
 
 Once the above changes are active, you can access your cluster through `sudo k3s kubectl` (e.g. `sudo k3s kubectl cluster-info`) or by using the generated kubeconfig file in `/etc/rancher/k3s/k3s.yaml`.
-Multi-node setup
 
 ## Multi-Node
 
@@ -45,7 +44,7 @@ Any other subsequent nodes can be added with a slightly different config:
 {
   services.k3s = {
     enable = true;
-    role = "server"; # Or "agent" for worker only nodes
+    role = "agent";
     token = "<randomized common secret>";
     serverAddr = "https://<ip of first node>:6443";
   };
