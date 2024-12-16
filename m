From: "Elia Argentieri" <elia@elinvention.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freshrss: fix empty extensions
Date: Mon, 16 Dec 2024 20:43:24 +0000
Message-ID: <365691.patch.90fddb842f59@nixpkgs.nixlore.dev>
In-Reply-To: <365691@nixpkgs.nixlore.dev>
References: <365691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365691/commits/90fddb842f596acfd979fc03738355db3eae60c0
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/freshrss.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 0e8bcc703efa..2faa1a6a590e 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -6,7 +6,9 @@ let
 
   extension-env = pkgs.buildEnv {
     name = "freshrss-extensions";
-    paths = cfg.extensions;
+    paths = cfg.extensions ++ [ (pkgs.runCommandLocal "mkdir-freshrss-extensions" {} ''
+        mkdir -p $out/share/freshrss/extensions/
+      '') ];
   };
   env-vars = {
     DATA_PATH = cfg.dataDir;
