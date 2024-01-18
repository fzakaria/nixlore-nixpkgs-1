From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-lib: fix automount generation after 9fbf82d9cb48
Date: Thu, 18 Jan 2024 05:35:01 +0000
Message-ID: <281687.patch.3d6a5ad6049b@nixpkgs.nixlore.dev>
In-Reply-To: <281687@nixpkgs.nixlore.dev>
References: <281687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281687/commits/3d6a5ad6049b9c55488b501b2a3b439586d7dd5e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one got missed in the refactor.
---
 nixos/lib/systemd-lib.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 22a7dd1ff9a1..347ee7303936 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -435,11 +435,10 @@ in rec {
 
   automountToUnit = name: def:
     { inherit (def) aliases wantedBy requiredBy enable overrideStrategy;
-      text = commonUnitText def +
-        ''
-          [Automount]
-          ${attrsToSection def.automountConfig}
-        '';
+      text = commonUnitText def ''
+        [Automount]
+        ${attrsToSection def.automountConfig}
+      '';
     };
 
   sliceToUnit = name: def:
