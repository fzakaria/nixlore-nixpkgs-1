From: "Peter Lehmann" <peter.lehmann@hetzner.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pdns-recursor: reload service on config change
Date: Sat, 07 Jun 2025 21:40:29 +0000
Message-ID: <414853.patch.fce8cd453ab5@nixpkgs.nixlore.dev>
In-Reply-To: <414853@nixpkgs.nixlore.dev>
References: <414853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414853/commits/fce8cd453ab5e0bd7dd26cb9a35e589c42cab4b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c586196e1739b21b378d27df691a764e7928c06b)
---
 nixos/modules/services/networking/pdns-recursor.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 42f609128b95..04ae59b7fca9 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -287,7 +287,10 @@ in
 
     systemd.packages = [ pkgs.pdns-recursor ];
 
-    systemd.services.pdns-recursor.wantedBy = [ "multi-user.target" ];
+    systemd.services.pdns-recursor = {
+      restartTriggers = [ config.environment.etc."/pdns-recursor/recursor.yml".source ];
+      wantedBy = [ "multi-user.target" ];
+    };
 
     users.users.pdns-recursor = {
       isSystemUser = true;
