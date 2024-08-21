From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/acme: use non deprecated CLI flag for `dnsPropagationCheck`
Date: Wed, 21 Aug 2024 21:58:22 +0000
Message-ID: <336412.patch.1bd7f1374dd1@nixpkgs.nixlore.dev>
In-Reply-To: <336412@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412/commits/1bd7f1374dd10c59b7d0fcee91925d101ccd7e6d
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index a9cb396f13fd..4af92d8779ef 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -217,7 +217,7 @@ let
 
     protocolOpts = if useDns then (
       [ "--dns" data.dnsProvider ]
-      ++ lib.optionals (!data.dnsPropagationCheck) [ "--dns.disable-cp" ]
+      ++ lib.optionals (!data.dnsPropagationCheck) [ "--dns.propagation-disable-ans" ]
       ++ lib.optionals (data.dnsResolver != null) [ "--dns.resolvers" data.dnsResolver ]
     ) else if data.s3Bucket != null then [ "--http" "--http.s3-bucket" data.s3Bucket ]
     else if data.listenHTTP != null then [ "--http" "--http.port" data.listenHTTP ]
