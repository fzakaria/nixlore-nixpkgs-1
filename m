From: "Pedro O. A. Regis" <pedroalencarregis@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: forces etcd to wait for etcd.pem and adds tests
Date: Thu, 20 Jun 2024 20:42:26 +0000
Message-ID: <321339.patch.db15dfcb888d@nixpkgs.nixlore.dev>
In-Reply-To: <321339@nixpkgs.nixlore.dev>
References: <321339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321339/commits/db15dfcb888dbb9fc02882d16a05a8fb471a4329
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The etcd unit was failing a few times, it spams journal logs.
It was producing messages like:

"Failed to start etcd key-value store."

Command to get the massage:
journalctl --unit etcd.service --boot \
--catalog --no-pager --full --priority=err \
--output="json" --output-fields="MESSAGE"
---
 nixos/modules/services/cluster/kubernetes/apiserver.nix | 1 +
 nixos/tests/kubernetes/dns.nix                          | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index fe9dacb8b93d..aeffe960c818 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -479,6 +479,7 @@ in
         };
       };
 
+      systemd.services.etcd.unitConfig.ConditionPathExists = "${top.secretsPath}/etcd.pem";
     })
 
   ];
diff --git a/nixos/tests/kubernetes/dns.nix b/nixos/tests/kubernetes/dns.nix
index 1b7145eb5d5e..265e42f29bea 100644
--- a/nixos/tests/kubernetes/dns.nix
+++ b/nixos/tests/kubernetes/dns.nix
@@ -109,6 +109,8 @@ let
 
       # check dns inside the container
       machine1.succeed("kubectl exec probe -- /bin/host redis.default.svc.cluster.local")
+
+      machine1.fail("journalctl --unit etcd.service --boot MESSAGE='Failed to start etcd key-value store.' --grep=.")
     '';
   };
 
@@ -151,6 +153,8 @@ let
 
       # check dns inside the container
       machine1.succeed("kubectl exec probe -- /bin/host redis.default.svc.cluster.local")
+
+      machine1.fail("journalctl --unit etcd.service --boot MESSAGE='Failed to start etcd key-value store.' --grep=.")
     '';
   };
 in {
