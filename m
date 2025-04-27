From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] varnish60Packages.{digest,dynamic,modules}: fix meta inheritance
Date: Sun, 27 Apr 2025 01:35:16 +0000
Message-ID: <402180.patch.e353138f86f6@nixpkgs.nixlore.dev>
In-Reply-To: <402180@nixpkgs.nixlore.dev>
References: <402180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402180/commits/e353138f86f62a047ff0ab1685727631480b38e7
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another edge case of #400458.

Reported-by: jopejoe1 <jopejoe1@missing.ninja>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/servers/varnish/digest.nix  | 2 +-
 pkgs/servers/varnish/dynamic.nix | 2 +-
 pkgs/servers/varnish/modules.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/varnish/digest.nix b/pkgs/servers/varnish/digest.nix
index 763e534a5697..21a307b0b4ba 100644
--- a/pkgs/servers/varnish/digest.nix
+++ b/pkgs/servers/varnish/digest.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Digest and HMAC vmod";
     homepage = "https://github.com/varnish/libvmod-digest";
-    inherit (varnish.meta) license platforms maintainers;
+    inherit (varnish.meta) license platforms teams;
   };
 }
diff --git a/pkgs/servers/varnish/dynamic.nix b/pkgs/servers/varnish/dynamic.nix
index da1df5fc50a6..c98d9f0fb0b2 100644
--- a/pkgs/servers/varnish/dynamic.nix
+++ b/pkgs/servers/varnish/dynamic.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Dynamic director similar to the DNS director from Varnish 3";
     homepage = "https://github.com/nigoroll/libvmod-dynamic";
-    inherit (varnish.meta) license platforms maintainers;
+    inherit (varnish.meta) license platforms teams;
   };
 }
diff --git a/pkgs/servers/varnish/modules.nix b/pkgs/servers/varnish/modules.nix
index c1cdb0277016..ad0b47915810 100644
--- a/pkgs/servers/varnish/modules.nix
+++ b/pkgs/servers/varnish/modules.nix
@@ -46,7 +46,7 @@ let
       meta = with lib; {
         description = "Collection of Varnish Cache modules (vmods) by Varnish Software";
         homepage = "https://github.com/varnish/varnish-modules";
-        inherit (varnish.meta) license platforms maintainers;
+        inherit (varnish.meta) license platforms teams;
       };
     };
 in
