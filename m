From: "Jacob Metz" <118211664+JacobMetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove unused webPushPrivateKey option
Date: Fri, 22 Nov 2024 22:00:38 +0000
Message-ID: <358260.patch.9721621a1f37@nixpkgs.nixlore.dev>
In-Reply-To: <358260@nixpkgs.nixlore.dev>
References: <358260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358260/commits/9721621a1f3719477962e108f995948e5d48add0
X-GitHub-Login: user12349872398470129740892375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
---
 nixos/modules/services/misc/ntfy-sh.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index a86df06c452d..d2791053052d 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -33,16 +33,6 @@ in
       '';
     };
 
-    webPushPrivateKey = lib.mkOption {
-      type = lib.types.str;
-      default = "";
-      description = ''
-        The private key for web push notifications.
-        For improved security, consider using 'webPushPrivateKeyFile' instead
-        which keeps credentials out of the Nix store.
-      '';
-    };
-
     webPushPrivateKeyFile = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
       default = null;
