From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add wineWow64Packages as acceptable test targets
Date: Sun, 23 Feb 2025 15:20:48 +0000
Message-ID: <384537.patch.2df9bf3523b6@nixpkgs.nixlore.dev>
In-Reply-To: <384537@nixpkgs.nixlore.dev>
References: <384537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384537/commits/2df9bf3523b66dbe5a8af28263d6f3a37ca523e8
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 nixos/tests/wine.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index ab7fbf6a0713..321469f72e68 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -75,5 +75,14 @@ listToAttrs (
       # This wayland combination times out after spending many hours.
       # https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.wine.wineWowPackages-wayland.x86_64-linux
       (pkgs.lib.remove "wayland" variants)
+    ++
+      map
+        (makeWineTest "wineWow64Packages" [
+          hello32
+          hello64
+        ])
+        # This wayland combination times out after spending many hours.
+        # https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.wine.wineWowPackages-wayland.x86_64-linux
+        (pkgs.lib.remove "wayland" variants)
   )
 )
