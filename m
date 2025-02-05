From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/kubernetes: disable unused cfssl endpoints
Date: Wed, 05 Feb 2025 20:01:52 +0000
Message-ID: <379688.patch.c484a9251b87@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688/commits/c484a9251b87dddcdb1655b5db5732ec41d38dee
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`newcert` in particular is unauthenticated and in the default
configuration. Anyone who can access the cfssl http endpoint can create
any certificate including kubernetes super admin access.
---
 nixos/modules/services/cluster/kubernetes/pki.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index e4f8cf44e703..6e8f86a017fb 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -148,6 +148,18 @@ in
         address = "0.0.0.0";
         tlsCert = cfsslCert;
         tlsKey = cfsslKey;
+        disable = lib.concatStringsSep "," [
+          "bundle"
+          "certinfo"
+          "crl"
+          "health"
+          "init_ca"
+          "newcert"
+          "newkey"
+          "revoke"
+          "scan"
+          "scaninfo"
+        ];
         configFile = toString (
           pkgs.writeText "cfssl-config.json" (
             builtins.toJSON {
