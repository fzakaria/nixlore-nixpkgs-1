From: "A Rager" <rager@eastshore.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Kubernetes CoreDNS to 1.12.2
Date: Thu, 19 Jun 2025 05:50:13 +0000
Message-ID: <418071.patch.f0c89a5afdf9@nixpkgs.nixlore.dev>
In-Reply-To: <418071@nixpkgs.nixlore.dev>
References: <418071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418071/commits/f0c89a5afdf93c38b53328418d487cb4ccec0f57
X-GitHub-Login: MisterRager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/addons/dns.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
index 0703bd7401f7..5b8060f9f0fa 100644
--- a/nixos/modules/services/cluster/kubernetes/addons/dns.nix
+++ b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
@@ -6,7 +6,7 @@
   ...
 }:
 let
-  version = "1.10.1";
+  version = "1.12.2";
   cfg = config.services.kubernetes.addons.dns;
   ports = {
     dns = 10053;
@@ -66,9 +66,9 @@ in
       type = lib.types.attrs;
       default = {
         imageName = "coredns/coredns";
-        imageDigest = "sha256:a0ead06651cf580044aeb0a0feba63591858fb2e43ade8c9dea45a6a89ae7e5e";
+        imageDigest = "sha256:af8c8d35a5d184b386c4a6d1a012c8b218d40d1376474c7d071bb6c07201f47d";
         finalImageTag = version;
-        sha256 = "0wg696920smmal7552a2zdhfncndn5kfammfa8bk8l7dz9bhk0y1";
+        sha256 = "5b21ae8179e7f10223eb2fec99e149d3e0a6747dce5edc2a87c9ade46f8091c3";
       };
     };
 
@@ -307,6 +307,7 @@ in
                   securityContext = {
                     allowPrivilegeEscalation = false;
                     capabilities = {
+                      add = [ "NET_BIND_SERVICE" ];
                       drop = [ "all" ];
                     };
                     readOnlyRootFilesystem = true;
