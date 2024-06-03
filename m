From: "Robin Hack" <hack.robin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filesender: FIX: missing format definition.
Date: Mon, 03 Jun 2024 11:33:26 +0000
Message-ID: <316885.patch.04c973335eee@nixpkgs.nixlore.dev>
In-Reply-To: <316885@nixpkgs.nixlore.dev>
References: <316885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316885/commits/04c973335eeea558f49aad967d26f28e0265a05a
X-GitHub-Login: marmolak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there is missing format definition in example.

Affected line:
default = format.lib.mkMixedArray [ "exampleauth:UserPass" ] {
---
 nixos/modules/services/web-apps/filesender.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/filesender.md b/nixos/modules/services/web-apps/filesender.md
index 44d066761b9a..bb971fb984e5 100644
--- a/nixos/modules/services/web-apps/filesender.md
+++ b/nixos/modules/services/web-apps/filesender.md
@@ -9,6 +9,9 @@ FileSender uses [SimpleSAMLphp](https://simplesamlphp.org/) for authentication,
 Minimal working instance of FileSender that uses password-authentication would look like this:
 
 ```nix
+let
+  format = pkgs.formats.php {};
+in
 {
   networking.firewall.allowedTCPPorts = [ 80 443 ];
   services.filesender = {
