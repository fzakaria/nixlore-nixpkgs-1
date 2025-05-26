From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus/exporters/nut: export all variables by default instead of an arbitrary selection
Date: Mon, 26 May 2025 15:38:02 +0000
Message-ID: <411147.patch.986178540172@nixpkgs.nixlore.dev>
In-Reply-To: <411147@nixpkgs.nixlore.dev>
References: <411147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411147/commits/986178540172e94c13c36db747b2667582426e5d
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/nut.nix      | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nut.nix b/nixos/modules/services/monitoring/prometheus/exporters/nut.nix
index 47b45d46f99e..229a0c15ef4f 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nut.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nut.nix
@@ -67,11 +67,9 @@ in
         --nut.server=${cfg.nutServer} \
         --web.listen-address="${cfg.listenAddress}:${toString cfg.port}" \
         ${optionalString (cfg.nutUser != "") "--nut.username=${cfg.nutUser}"} \
-        ${
-          optionalString (
-            cfg.nutVariables != [ ]
-          ) "--nut.vars_enable=${concatStringsSep "," cfg.nutVariables}"
-        } \
+        "--nut.vars_enable=${
+          optionalString (cfg.nutVariables != [ ]) (concatStringsSep "," cfg.nutVariables)
+        }" \
         ${concatStringsSep " " cfg.extraFlags}
     '';
   };
