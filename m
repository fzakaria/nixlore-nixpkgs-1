From: "Nymana" <andre.nyman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/maunium-stickerpicker: fix permissions
Date: Tue, 05 Mar 2024 15:06:35 +0000
Message-ID: <293520.patch.3f8d7cae1289@nixpkgs.nixlore.dev>
In-Reply-To: <293520@nixpkgs.nixlore.dev>
References: <293520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293520/commits/3f8d7cae1289597c268837bec8b6d236babcb673
X-GitHub-Login: hex3562
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/maunium-stickerpicker.nix | 3 ++-
 pkgs/top-level/all-packages.nix                         | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/maunium-stickerpicker.nix b/nixos/modules/services/matrix/maunium-stickerpicker.nix
index aaeeab867b49..b36009a0490a 100644
--- a/nixos/modules/services/matrix/maunium-stickerpicker.nix
+++ b/nixos/modules/services/matrix/maunium-stickerpicker.nix
@@ -6,7 +6,7 @@ let
       ${pkgs.maunium-stickerpicker}/bin/sticker-import $@ \
       --config ${cfg.dataDir}/config.json \
       --output-dir ${cfg.dataDir}/packs \
-      --session ${cfg.dataDir}/tgsession
+      --session ${cfg.dataDir}/tgsession.session
   '';
 
   sticker-pack = pkgs.writeShellScriptBin "sticker-pack" ''
@@ -156,6 +156,7 @@ in
           Group = cfg.user;
           WorkingDirectory = cfg.dataDir;
           StateDirectory = baseNameOf cfg.dataDir;
+          StateDirectoryMode = "770";
           UMask = "007";
         };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5de7219b376e..b80192054284 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10042,6 +10042,8 @@ with pkgs;
 
   mautrix-whatsapp = callPackage ../servers/mautrix-whatsapp { };
 
+  maunium-stickerpicker = callPackage ../servers/maunium-stickerpicker { };
+
   mcfly = callPackage ../tools/misc/mcfly { };
 
   m2r = with python3Packages; toPythonApplication m2r;
