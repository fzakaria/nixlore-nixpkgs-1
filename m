From: "Joel Koen" <mail@joelkoen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/conduit: wait for network-online.target
Date: Mon, 04 Nov 2024 12:15:38 +0000
Message-ID: <353634.patch.0d04728ee390@nixpkgs.nixlore.dev>
In-Reply-To: <353634@nixpkgs.nixlore.dev>
References: <353634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353634/commits/0d04728ee39040de5b6dd0eb1711cc3d100de3cb
X-GitHub-Login: joelkoen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/conduit.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index c484f67327d8..98ed19abd366 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -111,6 +111,8 @@ in
         description = "Conduit Matrix Server";
         documentation = [ "https://gitlab.com/famedly/conduit/" ];
         wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
         environment = lib.mkMerge ([
           { CONDUIT_CONFIG = configFile; }
           cfg.extraEnvironment
