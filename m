From: "strawbee" <henigingames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] manuskript: override python version
Date: Mon, 22 Jul 2024 05:56:30 +0000
Message-ID: <329075.patch.4ac9e605fa71@nixpkgs.nixlore.dev>
In-Reply-To: <329075@nixpkgs.nixlore.dev>
References: <329075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329075/commits/4ac9e605fa712087ff1975c110379e7ff8b0c9eb
X-GitHub-Login: StillToad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5a285502f32..c7b1adcb5f82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30891,7 +30891,9 @@ with pkgs;
     }
   );
 
-  manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
+  manuskript = libsForQt5.callPackage ../applications/editors/manuskript {
+    python3Packages = python311Packages;
+  };
 
   metacubexd = callPackage ../by-name/me/metacubexd/package.nix {
     pnpm = callPackage ../development/tools/pnpm/generic.nix {
