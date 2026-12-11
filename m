From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] kube-state-metrics: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:17:35 +0000
Message-ID: <600999.patch.9b8fef1461b6@nixpkgs.nixlore.dev>
In-Reply-To: <600999@nixpkgs.nixlore.dev>
References: <600999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600999/commits/9b8fef1461b64289a907c1247bf32ee287ca7dbd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-state-metrics/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ku/kube-state-metrics/package.nix b/pkgs/by-name/ku/kube-state-metrics/package.nix
index dd2b1046ba8f..ea78944e2d76 100644
--- a/pkgs/by-name/ku/kube-state-metrics/package.nix
+++ b/pkgs/by-name/ku/kube-state-metrics/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
     "./tools"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/kubernetes/kube-state-metrics";
     description = "Add-on agent to generate and expose k8s cluster-level metrics";
