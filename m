From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ct/tasks.nix: run pkgs/test/release/release-attrpaths-superset.nix
Date: Sun, 03 Dec 2023 06:14:08 +0000
Message-ID: <271819.patch.d173236527fc@nixpkgs.nixlore.dev>
In-Reply-To: <271819@nixpkgs.nixlore.dev>
References: <271819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271819/commits/d173236527fc2b4aa6058f066b3d9f43e046c71d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ct/tasks.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ct/tasks.nix b/ct/tasks.nix
index 971d3df83af9..80641a99d685 100644
--- a/ct/tasks.nix
+++ b/ct/tasks.nix
@@ -34,6 +34,10 @@ let
       ${pkgs.nix}/bin/nix-build ./pkgs/test/release
     '';
 
+    pkgs-test-release-release-attrpaths-superset =''
+      ${pkgs.nix}/bin/nix-build ./pkgs/test/release/release-attrpaths-superset.nix -A pass
+    '';
+
     libtests = ''
       ${pkgs.nix}/bin/nix-build ./lib/tests/release.nix
     '';
