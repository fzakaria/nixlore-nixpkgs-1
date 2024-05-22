From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rbw: use rust 1.76
Date: Wed, 22 May 2024 07:30:08 +0000
Message-ID: <313591.patch.d92026785d96@nixpkgs.nixlore.dev>
In-Reply-To: <313591@nixpkgs.nixlore.dev>
References: <313591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313591/commits/d92026785d961e5eb40f15c64f70d99960eca6dc
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60680549b54f..764271acd5f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12453,7 +12453,9 @@ with pkgs;
 
   revolt-desktop = callPackage ../applications/networking/instant-messengers/revolt-desktop { };
 
-  rbw = callPackage ../tools/security/rbw { };
+  rbw = callPackage ../tools/security/rbw {
+    inherit (rustPackages_1_76) rustPlatform;
+  };
 
   remarshal = with python3Packages; toPythonApplication remarshal;
 
