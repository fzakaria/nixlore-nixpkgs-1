From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/colord: use StateDirectory for state, not home
Date: Sun, 11 Feb 2024 21:37:07 +0000
Message-ID: <288142.patch.82684efbb2a3@nixpkgs.nixlore.dev>
In-Reply-To: <288142@nixpkgs.nixlore.dev>
References: <288142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288142/commits/82684efbb2a3332efe992c7b6cbc8ef5ce38fdfb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `colord-1.4.7` upstream `.service` unit enabled protection of most
paths from write like system and home. This broke `colord` service
startup as it relied on it's home to be writable to use it as a state.

The change switches to `StateDirectory` to run on top of upsteam
hardening options.
---
 nixos/modules/services/x11/colord.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/colord.nix b/nixos/modules/services/x11/colord.nix
index cb7b9096e5db..fd223391d529 100644
--- a/nixos/modules/services/x11/colord.nix
+++ b/nixos/modules/services/x11/colord.nix
@@ -26,11 +26,16 @@ in {
 
     systemd.packages = [ pkgs.colord ];
 
+    systemd.services.colord = {
+      serviceConfig = {
+        StateDirectory = "colord";
+      };
+    };
+
     systemd.tmpfiles.packages = [ pkgs.colord ];
 
     users.users.colord = {
       isSystemUser = true;
-      home = "/var/lib/colord";
       group = "colord";
     };
 
