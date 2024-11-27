From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lvm: expand enable description to better inform users about their actions
Date: Wed, 27 Nov 2024 21:38:20 +0000
Message-ID: <359677.patch.bcec3e7a5c8b@nixpkgs.nixlore.dev>
In-Reply-To: <359677@nixpkgs.nixlore.dev>
References: <359677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359677/commits/bcec3e7a5c8b738e1500b549b7264f04bd23ba83
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9f3a296d311b1a08fffafad4f53fbd240d5b9e7)
---
 nixos/modules/tasks/lvm.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index 4d1018978eaf..f72aa5fc0a7c 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -7,6 +7,13 @@ in {
   options.services.lvm = {
     enable = mkEnableOption "lvm2" // {
       default = true;
+      description = ''
+        Whether to enable lvm2.
+
+        :::{.note}
+        The lvm2 package contains device-mapper udev rules and without those tools like cryptsetup do not fully function!
+        :::
+      '';
     };
 
     package = mkOption {
