From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport_11: add patch for recursive chown vulnerability
Date: Thu, 23 Nov 2023 23:43:48 +0000
Message-ID: <269524.patch.c2d3e959281a@nixpkgs.nixlore.dev>
In-Reply-To: <269524@nixpkgs.nixlore.dev>
References: <269524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269524/commits/c2d3e959281a830ed6099b9e2e696746f72a4a2d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no known CVE, but warranted a security release of teleport
12+
---
 pkgs/servers/teleport/11/default.nix | 11 +++++++++--
 pkgs/servers/teleport/generic.nix    |  4 +++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/teleport/11/default.nix b/pkgs/servers/teleport/11/default.nix
index 269ec4f78ad8..740845406b7e 100644
--- a/pkgs/servers/teleport/11/default.nix
+++ b/pkgs/servers/teleport/11/default.nix
@@ -1,4 +1,4 @@
-{ callPackage, ... }@args:
+{ callPackage, fetchpatch, ... }@args:
 callPackage ../generic.nix ({
   version = "11.3.25";
   hash = "sha256-KIbRn90BUJp8Uc8GMHuIMMSn5tJQbxzE0ntngx1ELaE=";
@@ -10,4 +10,11 @@ callPackage ../generic.nix ({
       "rdp-rs-0.1.0" = "sha256-GJfUyiYQwcDTMqt+iik3mFI0f6mu13RJ2XuoDzlg9sU=";
     };
   };
-} // builtins.removeAttrs args [ "callPackage" ])
+  goPatches = [
+    (fetchpatch {
+      name = "recursive-chown-vuln-fix.patch";
+      url = "https://github.com/gravitational/teleport/commit/1ffde1695bf9614df87a40a4845e315e227bb35d.patch";
+      hash = "sha256-fcAlaJEcQJQl0TuzfXKg1nNdnDYmppD+ntDOLAT8xAY=";
+    })
+  ];
+} // builtins.removeAttrs args [ "callPackage" "fetchpatch" ])
diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 2598315f1c52..191eccd8c240 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -17,6 +17,8 @@
 , yarn2nix-moretea
 , nixosTests
 
+, goPatches ? []
+
 , withRdpClient ? true
 
 , version
@@ -118,7 +120,7 @@ buildGoModule rec {
     ./test.patch
     ./0001-fix-add-nix-path-to-exec-env.patch
     ./rdpclient.patch
-  ];
+  ] ++ goPatches;
 
   # Reduce closure size for client machines
   outputs = [ "out" "client" ];
