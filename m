From: =?utf-8?q?Tomek_Ma=C5=84ko?= <tomek.manko@railgun-solutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad: fix versioning for 1.8
Date: Fri, 31 May 2024 20:38:09 +0000
Message-ID: <316247.patch.63abc9b9679d@nixpkgs.nixlore.dev>
In-Reply-To: <316247@nixpkgs.nixlore.dev>
References: <316247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316247/commits/63abc9b9679d2373ac6dbc95ab518fce521d467d
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nomad/default.nix             | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                      |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index dca404c73db2..d90124cbc4dd 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -81,6 +81,18 @@ rec {
   };
 
   nomad_1_7 = generic {
+    buildGoModule = buildGo121Module;
+    version = "1.7.7";
+    sha256 = "sha256-4nuRheidR6rIoytrnDQdIP69f+sBLJ3Ias5DvqVaLFc=";
+    vendorHash = "sha256-ZuaD8iDsT+/eW0QUavf485R804Jtjl76NcQWYHA8QII=";
+    license = lib.licenses.bsl11;
+    passthru.tests.nomad = nixosTests.nomad;
+    preCheck = ''
+      export PATH="$PATH:$NIX_BUILD_TOP/go/bin"
+    '';
+  };
+
+  nomad_1_8 = generic {
     buildGoModule = buildGo121Module;
     version = "1.8.0";
     sha256 = "sha256-j/9wvnxYhv6h344904cO2Fi6pNeSV5IfcqS4mSjDqpo=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e023ef95976..688dfdd6c7a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10940,6 +10940,7 @@ with pkgs;
     nomad_1_5
     nomad_1_6
     nomad_1_7
+    nomad_1_8
     ;
 
   nomad-autoscaler = callPackage ../applications/networking/cluster/nomad-autoscaler { };
