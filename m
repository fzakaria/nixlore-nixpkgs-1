From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/conduit: add global.registration_token option
Date: Thu, 16 Nov 2023 17:21:10 +0000
Message-ID: <267930.patch.a0df054741d3@nixpkgs.nixlore.dev>
In-Reply-To: <267930@nixpkgs.nixlore.dev>
References: <267930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267930/commits/a0df054741d36509e381448bbc147dbda815787b
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/conduit.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index 3d2738c4c3d8..ce70169742d1 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -50,6 +50,11 @@ in
             default = false;
             description = "Whether new users can register on this server.";
           };
+          global.registration_token = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            description = "Token required during registration.";
+          };
           global.allow_encryption = lib.mkOption {
             type = lib.types.bool;
             default = true;
