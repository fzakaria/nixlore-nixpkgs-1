From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] fish: don't generate man pages in the test VM
Date: Sat, 21 Dec 2024 22:39:03 +0000
Message-ID: <367229.patch.8b63e944e34d@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229/commits/8b63e944e34d3b0bdf06cf4716e1468a8ae06c29
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fish.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
index 61a81f5c6d0c..84ffd71f7ddc 100644
--- a/nixos/tests/fish.nix
+++ b/nixos/tests/fish.nix
@@ -10,6 +10,9 @@
         coreutils
         procps # kill collides with coreutils' to test https://github.com/NixOS/nixpkgs/issues/56432
       ];
+
+      # Avoid slow man cache build
+      documentation.man.enable = false;
     };
 
   testScript =
