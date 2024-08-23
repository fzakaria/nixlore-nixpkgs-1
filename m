From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomerium: add patch for CVE-2024-39315
Date: Fri, 23 Aug 2024 20:52:17 +0000
Message-ID: <336868.patch.533dacda7c1e@nixpkgs.nixlore.dev>
In-Reply-To: <336868@nixpkgs.nixlore.dev>
References: <336868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336868/commits/533dacda7c1e1be6fe65c8d63253582930b0e49e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/pomerium/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/pomerium/default.nix b/pkgs/servers/http/pomerium/default.nix
index 6fe47f985392..2ac7b3b7e2ed 100644
--- a/pkgs/servers/http/pomerium/default.nix
+++ b/pkgs/servers/http/pomerium/default.nix
@@ -1,5 +1,6 @@
 { buildGoModule
 , fetchFromGitHub
+, fetchpatch
 , callPackage
 , lib
 , envoy
@@ -54,7 +55,14 @@ buildGoModule rec {
   ];
 
   # patch pomerium to allow use of external envoy
-  patches = [ ./external-envoy.diff ];
+  patches = [
+    ./external-envoy.diff
+    (fetchpatch {
+      name = "CVE-2024-39315.patch";
+      url = "https://github.com/pomerium/pomerium/commit/4c7c4320afb2ced70ba19b46de1ac4383f3daa48.patch";
+      hash = "sha256-Hn8jGdPSJnq0I3mhtNFIc4AfpXYVSj3FK2FKR5XUbVM=";
+    })
+  ];
 
   ldflags = let
     # Set a variety of useful meta variables for stamping the build with.
