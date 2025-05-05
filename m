From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/direnv: fix DIRENV_CONFIG not being set in hooks
Date: Mon, 05 May 2025 23:41:56 +0000
Message-ID: <404518.patch.d2f03f4de821@nixpkgs.nixlore.dev>
In-Reply-To: <404518@nixpkgs.nixlore.dev>
References: <404518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404518/commits/d2f03f4de821156b7e0f972eee3f309f95e6571f
X-GitHub-Login: lyynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/direnv.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index 2558985a822e..5c3c03c05103 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -143,15 +143,16 @@ in
         (pkgs.symlinkJoin {
           inherit (cfg.package) name;
           paths = [ cfg.package ];
-          nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
           postBuild = ''
-            wrapProgram "$out/bin/direnv" \
-              --set-default 'DIRENV_CONFIG' '/etc/direnv'
             rm -rf "$out/share/fish"
           '';
         })
       ];
 
+      variables = {
+        DIRENV_CONFIG = "/etc/direnv";
+      };
+
       etc = {
         "direnv/direnv.toml" = lib.mkIf (cfg.settings != { }) {
           source = format.generate "direnv.toml" cfg.settings;
