From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nezha-agent: add extraFlags
Date: Mon, 28 Oct 2024 17:35:45 +0000
Message-ID: <351945.patch.68b122d2f6e3@nixpkgs.nixlore.dev>
In-Reply-To: <351945@nixpkgs.nixlore.dev>
References: <351945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351945/commits/68b122d2f6e39e5c53510529c5acd0c7bc52dd8b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/nezha-agent.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/monitoring/nezha-agent.nix b/nixos/modules/services/monitoring/nezha-agent.nix
index 6b8d0f58177e..e51328e48795 100644
--- a/nixos/modules/services/monitoring/nezha-agent.nix
+++ b/nixos/modules/services/monitoring/nezha-agent.nix
@@ -92,6 +92,14 @@ in
           Address to the dashboard
         '';
       };
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [ "--gpu" ];
+        description = ''
+          Extra command-line flags passed to nezha-agent.
+        '';
+      };
     };
   };
 
@@ -125,6 +133,7 @@ in
         ++ lib.optional cfg.gpu "--gpu"
         ++ lib.optional cfg.temperature "--temperature"
         ++ lib.optional cfg.useIPv6CountryCode "--use-ipv6-countrycode"
+        ++ cfg.extraFlags
       );
       wantedBy = [ "multi-user.target" ];
     };
