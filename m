From: "budimanjojo" <budimanjojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/fireqos: fix service not being enabled
Date: Tue, 03 Dec 2024 20:13:06 +0000
Message-ID: <361542.patch.243c725b8c71@nixpkgs.nixlore.dev>
In-Reply-To: <361542@nixpkgs.nixlore.dev>
References: <361542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361542/commits/243c725b8c71280d233a917e0b9aecaafe99169a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: budimanjojo <budimanjojo@gmail.com>
(cherry picked from commit 7ed1bb9467ff4ed0d298b40b4b927ee6e219de6c)
---
 nixos/modules/services/networking/fireqos.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/fireqos.nix b/nixos/modules/services/networking/fireqos.nix
index aa7d8c2c03ef..eef54f2e5536 100644
--- a/nixos/modules/services/networking/fireqos.nix
+++ b/nixos/modules/services/networking/fireqos.nix
@@ -35,6 +35,7 @@ in {
     systemd.services.fireqos = {
       description = "FireQOS";
       after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = true;
