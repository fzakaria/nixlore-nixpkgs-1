From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] deliantra-server: replace reference to perl540 with perl
Date: Thu, 17 Oct 2024 14:07:45 +0000
Message-ID: <349288.patch.f01b5e1e7900@nixpkgs.nixlore.dev>
In-Reply-To: <349288@nixpkgs.nixlore.dev>
References: <349288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349288/commits/f01b5e1e7900038b05953cd6cfeee3f906e13238
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13e2179df50d..9f4dc284f9e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34585,11 +34585,7 @@ with pkgs;
 
   darkplaces = callPackage ../games/darkplaces { };
 
-  deliantra-server = callPackage ../games/deliantra/server.nix {
-    # perl538 defines 'struct object' in sv.h. many conflicts result
-    perl = perl540;
-    perlPackages = perl540Packages;
-  };
+  deliantra-server = callPackage ../games/deliantra/server.nix { };
   deliantra-arch = callPackage ../games/deliantra/arch.nix { };
   deliantra-maps = callPackage ../games/deliantra/maps.nix { };
   deliantra-data = callPackage ../games/deliantra/data.nix { };
