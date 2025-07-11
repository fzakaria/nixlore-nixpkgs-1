From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update nixos/modules/services/networking/rustical.nix
Date: Fri, 11 Jul 2025 00:00:49 +0000
Message-ID: <424188.patch.3c2f928dcfeb@nixpkgs.nixlore.dev>
In-Reply-To: <424188@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188/commits/3c2f928dcfeb61aa0572e2020376476c4e2a273b
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/networking/rustical.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
index 3ee52524d95f..729e41995c83 100644
--- a/nixos/modules/services/networking/rustical.nix
+++ b/nixos/modules/services/networking/rustical.nix
@@ -135,8 +135,8 @@ in
           ProtectControlGroups = "yes";
           ProtectProc = "invisible";
           ProcSubset = "pid";
-          CapabilityBoundingSet = "";
-          AmbientCapabilities = "";
+          CapabilityBoundingSet = lib.optionals (cfg.settings.http.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
+          AmbientCapabilities = lib.optionals (cfg.settings.http.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
           PrivateDevices = "yes";
           PrivateTmp = "yes";
           NoNewPrivileges = "yes";
