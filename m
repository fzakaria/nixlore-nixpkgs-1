From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update nixos/modules/services/databases/postgresql.nix
Date: Mon, 04 Nov 2024 20:37:46 +0000
Message-ID: <353707.patch.b3dbad3aa43a@nixpkgs.nixlore.dev>
In-Reply-To: <353707@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707/commits/b3dbad3aa43a287711475b07280221744c59ce53
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/databases/postgresql.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index ca790a787df4..215828699827 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -485,9 +485,9 @@ in
       '';
     }) cfg.ensureUsers;
 
-    warnings = lib.optional (cfg.enableTCPIP == true)
-     "Behaviour of `services.postgresql.enableTCPIP` changed from binding on all interfaces to binding
-     on localhost in addition to the unix socket.";
+    warnings = lib.optional (cfg.enableTCPIP == true) ''
+      Behaviour of `services.postgresql.enableTCPIP` changed from binding on all interfaces to binding on localhost in addition to the unix socket.
+    '';
 
     services.postgresql.settings =
       {
