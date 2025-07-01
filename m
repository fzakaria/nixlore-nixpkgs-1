From: "jason" <jason@whydoesnothing.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ocis: add ACME support and initialization service
Date: Tue, 01 Jul 2025 04:00:31 +0000
Message-ID: <421382.patch.9e05516f9229@nixpkgs.nixlore.dev>
In-Reply-To: <421382@nixpkgs.nixlore.dev>
References: <421382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421382/commits/9e05516f92290385b9faf7a4ba3c429cce6e533e
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add useACMEHost option for existing ACME certificates
- Add initialization script and systemd service
- Ensures oCIS is properly initialized before main service starts
corrected default package
---
 nixos/modules/services/web-apps/ocis.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index de1e8f0e9777..c75e566fb2b2 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -75,8 +75,8 @@ in {
 
     package = mkOption {
       type = types.package;
-      default = pkgs.ocis_7-bin;
-      defaultText = literalExpression "pkgs.ocis_7-bin";
+      default = pkgs.ocis_5-bin;
+      defaultText = literalExpression "pkgs.ocis_5-bin";
       description = ''
         The ocis package to use for the service.
         This allows you to specify a custom package or override the default.
