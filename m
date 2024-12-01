From: "Boris Bera" <beraboris@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] coredns: crash if unable to insert plugin around other plugin
Date: Sun, 01 Dec 2024 16:36:31 +0000
Message-ID: <360798.patch.b2b51acb41c3@nixpkgs.nixlore.dev>
In-Reply-To: <360798@nixpkgs.nixlore.dev>
References: <360798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798/commits/b2b51acb41c34c05471d09077eae94ac3cdb3752
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 5e9502bb0da2..109b6ac2ec76 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -47,9 +47,21 @@ buildGoModule rec {
         else if position == "start-of-file" then
           "sed -i '1i ${formatPlugin plugin}' plugin.cfg"
         else if lib.hasAttrByPath [ "before" ] position then
-          "sed -i '/^${position.before}:/i ${formatPlugin plugin}' plugin.cfg"
+          ''
+            if ! grep -q '^${position.before}:' plugin.cfg; then
+              echo 'Failed to insert ${plugin.name} before ${position.before} in plugin.cfg: ${position.before} is not in plugin.cfg'
+              exit 1
+            fi
+            sed -i '/^${position.before}:/i ${formatPlugin plugin}' plugin.cfg
+          ''
         else if lib.hasAttrByPath [ "after" ] position then
-          "sed -i '/^${position.after}:/a ${formatPlugin plugin}' plugin.cfg"
+          ''
+            if ! grep -q '^${position.after}:' plugin.cfg; then
+              echo 'Failed to insert ${plugin.name} after ${position.after} in plugin.cfg: ${position.after} is not in plugin.cfg'
+              exit 1
+            fi
+            sed -i '/^${position.after}:/a ${formatPlugin plugin}' plugin.cfg
+          ''
         else
           throw ''
             Unsupported position value in externalPlugin:
