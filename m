From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: 4.18.19 -> 4.39.0
Date: Sun, 16 Mar 2025 19:20:27 +0000
Message-ID: <390462.patch.cab7092bf75f@nixpkgs.nixlore.dev>
In-Reply-To: <390462@nixpkgs.nixlore.dev>
References: <390462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390462/commits/cab7092bf75f434fd45759e250ac7ddb27131def
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/authelia/authelia/releases/tag/v4.39.0
Full changelog: https://github.com/authelia/authelia/compare/v4.38.19...v4.39.0
---
 pkgs/servers/authelia/sources.nix | 8 ++++----
 pkgs/top-level/all-packages.nix   | 1 -
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/authelia/sources.nix b/pkgs/servers/authelia/sources.nix
index 457836b104b5..d4b61e978af9 100644
--- a/pkgs/servers/authelia/sources.nix
+++ b/pkgs/servers/authelia/sources.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub }:
 rec {
   pname = "authelia";
-  version = "4.38.19";
+  version = "4.39.0";
 
   src = fetchFromGitHub {
     owner = "authelia";
     repo = "authelia";
     rev = "v${version}";
-    hash = "sha256-VqdSDrvsue8NqUNN5H++psxAyvvSyFNqt2U8yUXhTo8=";
+    hash = "sha256-c94TLYGCFjvxhrOP3EHHRcmqUSXVXXPwjRiDjSaeLuw=";
   };
-  vendorHash = "sha256-NONSCqRalxZq1n0Q3fXKVXpkALkoyIl3+Fsx7Xb3M2w=";
-  pnpmDepsHash = "sha256-9ZqAoktMS28GTqbOsWDYUsS1H0unWSEPO0Z2b5xXV54=";
+  vendorHash = "sha256-FE4YABsWKhifVjdzJSnjWPesjuSe/hWDa6oTg8MZjo8=";
+  pnpmDepsHash = "sha256-4NWPMGRlOoZgITIG1dmUd82xes4ze0uim2pQHGfsC90=";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c68165169943..061e0c8fba1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1637,7 +1637,6 @@ with pkgs;
   };
 
   authelia = callPackage ../servers/authelia {
-    buildGoModule = buildGo123Module;
     pnpm = pnpm_10;
   };
 
