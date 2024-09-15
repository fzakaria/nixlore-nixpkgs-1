From: "Eman Resu" <ellakalle6+laptop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nautilus-open-any-terminal: add required config from project README so module functions intuitively
Date: Sun, 15 Sep 2024 16:45:20 +0000
Message-ID: <342104.patch.f78e6b8839bc@nixpkgs.nixlore.dev>
In-Reply-To: <342104@nixpkgs.nixlore.dev>
References: <342104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342104/commits/f78e6b8839bc908849a385ed05a8ed536194ab85
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stunkymonkey/nautilus-open-any-terminal/blob/bb0fe33c48770ae9774ad27034152d185def2b67/README.md#nixpkgs-nixos-
---
 nixos/modules/programs/nautilus-open-any-terminal.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/programs/nautilus-open-any-terminal.nix b/nixos/modules/programs/nautilus-open-any-terminal.nix
index ff0e77607b5e..f878a9f26139 100644
--- a/nixos/modules/programs/nautilus-open-any-terminal.nix
+++ b/nixos/modules/programs/nautilus-open-any-terminal.nix
@@ -22,6 +22,12 @@ in
       nautilus-python
       nautilus-open-any-terminal
     ];
+
+    environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${pkgs.nautilus-python}/lib/nautilus/extensions-4";
+    environment.pathsToLink = [
+      "/share/nautilus-python/extensions"
+    ];
+
     programs.dconf = lib.optionalAttrs (cfg.terminal != null) {
       enable = true;
       profiles.user.databases = [{
