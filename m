From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keycloak: Enable Dual-Stack by default.
Date: Sun, 01 Dec 2024 19:28:30 +0000
Message-ID: <360845.patch.dd5ac98f894b@nixpkgs.nixlore.dev>
In-Reply-To: <360845@nixpkgs.nixlore.dev>
References: <360845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360845/commits/dd5ac98f894b4ad6b1f2be8517d47d1a885ec52e
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keycloak already has Dual-Stack made the default for a while:
https://github.com/keycloak/keycloak/pull/21340/files#diff-28d941fe33e0f8217892e8096ba7152ba9ade67e3b2c3f0ce31a333d90cc339d
---
 nixos/modules/services/web-apps/keycloak.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index f7c7ea9ab1fb..b8dc9e2ef0dd 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -281,8 +281,8 @@ in
           options = {
             http-host = mkOption {
               type = str;
-              default = "0.0.0.0";
-              example = "127.0.0.1";
+              default = "::";
+              example = "::1";
               description = ''
                 On which address Keycloak should accept new connections.
               '';
