From: "Peter Lehmann" <peter.lehmann@hetzner.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pdns-recursor: reload service on config change
Date: Sat, 07 Jun 2025 12:30:52 +0000
Message-ID: <414732.patch.c586196e1739@nixpkgs.nixlore.dev>
In-Reply-To: <414732@nixpkgs.nixlore.dev>
References: <414732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414732/commits/c586196e1739b21b378d27df691a764e7928c06b
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
