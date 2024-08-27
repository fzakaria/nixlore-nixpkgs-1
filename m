From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/56] nixos/services.networking.websockify: fmt
Date: Tue, 27 Aug 2024 19:58:47 +0000
Message-ID: <337780.patch.fa2b8fd8ad78@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/fa2b8fd8ad78fe623e76a1032382bf254ae3cbca
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/websockify.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/websockify.nix b/nixos/modules/services/networking/websockify.nix
index 5ca2eb3d3d17..7b3c38593de5 100644
--- a/nixos/modules/services/networking/websockify.nix
+++ b/nixos/modules/services/networking/websockify.nix
@@ -52,7 +52,9 @@ in
     systemd.targets.default-websockify = {
       description = "Target to start all default websockify@ services";
       unitConfig.X-StopOnReconfiguration = true;
-      wants = lib.mapAttrsToList (name: value: "websockify@${name}:${toString value}.service") cfg.portMap;
+      wants = lib.mapAttrsToList (
+        name: value: "websockify@${name}:${toString value}.service"
+      ) cfg.portMap;
       wantedBy = [ "multi-user.target" ];
     };
   };
