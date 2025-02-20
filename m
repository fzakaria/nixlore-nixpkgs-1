From: "Ben Mayer" <info@leocodes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regreet: set right data dir (NixOS#377585)
Date: Thu, 20 Feb 2025 21:58:08 +0000
Message-ID: <383764.patch.b3fed22ea8c2@nixpkgs.nixlore.dev>
In-Reply-To: <383764@nixpkgs.nixlore.dev>
References: <383764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383764/commits/b3fed22ea8c206dc126e6950555675a05f0e3f4f
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/regreet.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 3c8e588359b5..d865b1008b45 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -167,10 +167,15 @@ in
           group = config.users.users.${config.services.greetd.settings.default_session.user}.group;
           mode = "0755";
         };
+        dataDir =
+          if lib.versionAtLeast (cfg.package.version) "0.2.0" then
+            { "/var/lib/regreet".d = defaultConfig; }
+          else
+            { "/var/cache/regreet".d = defaultConfig; };
       in
       {
         "/var/log/regreet".d = defaultConfig;
-        "/var/cache/regreet".d = defaultConfig;
-      };
+      }
+      // dataDir;
   };
 }
