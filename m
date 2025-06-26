From: "Damnjelly" <juinen@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Settings description explains the 'if settings == { }', and changed writeJSON pacakge name for better rebuild readability
Date: Thu, 26 Jun 2025 17:56:14 +0000
Message-ID: <420300.patch.37ca59e16298@nixpkgs.nixlore.dev>
In-Reply-To: <420300@nixpkgs.nixlore.dev>
References: <420300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420300/commits/37ca59e16298450b11208ff6094d9eb1cafe436f
X-GitHub-Login: Damnjelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/filebrowser-quantum.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/filebrowser-quantum.nix b/nixos/modules/services/web-apps/filebrowser-quantum.nix
index f2eb2c0254e6..fb7febb740b4 100644
--- a/nixos/modules/services/web-apps/filebrowser-quantum.nix
+++ b/nixos/modules/services/web-apps/filebrowser-quantum.nix
@@ -108,7 +108,9 @@ in
       };
       description = # markdown
         ''
-          Configuration settings for filebrowser. The defaults are the default settings generated using `Filebrowser setup` All configuration settings with explaination can be found [here](https://github.com/gtsteffaniak/filebrowser/wiki/Full-Config-Example)
+          Configuration settings for filebrowser.
+          The defaults are the default settings generated using `Filebrowser setup` All configuration settings with explaination can be found [here](https://github.com/gtsteffaniak/filebrowser/wiki/Full-Config-Example).
+          If settings = { } then the config.yaml in the home directory will be used.
         '';
       example = # nix
         ''
@@ -321,9 +323,9 @@ in
           let
             config =
               if (cfg.settings == { }) then
-                "./config.yaml"
+                "${cfg.home}/config.yaml"
               else
-                pkgs.writers.writeJSON "config.yaml" cfg.settings;
+                pkgs.writers.writeJSON "filebrowswer-quantum-config.yaml" cfg.settings;
           in
           "${lib.getExe cfg.package} -c ${config}";
 
