From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/direnv: fix option accessed but not defined
Date: Sat, 19 Apr 2025 05:47:22 +0000
Message-ID: <399966.patch.de2f890b896c@nixpkgs.nixlore.dev>
In-Reply-To: <399966@nixpkgs.nixlore.dev>
References: <399966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399966/commits/de2f890b896c037c1e9f8a088f3e3ca3b9511b52
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nixos/modules/programs/direnv.nix

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 nixos/modules/programs/direnv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index ec000d2cbf50..2558985a822e 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -153,9 +153,9 @@ in
       ];
 
       etc = {
-        "direnv/direnv.toml".source = lib.mkIf (cfg.settings != { }) (
-          format.generate "direnv.toml" cfg.settings
-        );
+        "direnv/direnv.toml" = lib.mkIf (cfg.settings != { }) {
+          source = format.generate "direnv.toml" cfg.settings;
+        };
         "direnv/direnvrc".text = ''
           ${lib.optionalString cfg.nix-direnv.enable ''
             #Load nix-direnv
