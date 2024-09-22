From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/64] nixos/quassel: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:47 +0000
Message-ID: <343796.patch.1a0c1b6c6bcf@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/1a0c1b6c6bcfff111d39bb91ddcfe81e2292e35d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/quassel.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
index 30b61dd9e599..8de03062d205 100644
--- a/nixos/modules/services/networking/quassel.nix
+++ b/nixos/modules/services/networking/quassel.nix
@@ -103,9 +103,7 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - ${user} - - -"
-    ];
+    systemd.tmpfiles.settings."10-quassel".${cfg.dataDir}.d.user = user;
 
     systemd.services.quassel =
       { description = "Quassel IRC client daemon";
