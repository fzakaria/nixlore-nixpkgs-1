From: "alex" <alexostresso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/evremap: extend key type
Date: Sat, 07 Dec 2024 03:08:09 +0000
Message-ID: <362661.patch.b282ad165a8c@nixpkgs.nixlore.dev>
In-Reply-To: <362661@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661/commits/b282ad165a8c4c433a8cefd9e237d4260d0bbc1a
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allow the key to be remapped start with BTN as well as KEY,
to enable remapping of mouse buttons
---
 nixos/modules/services/misc/evremap.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
index 9508955d8171..24832adba10a 100644
--- a/nixos/modules/services/misc/evremap.nix
+++ b/nixos/modules/services/misc/evremap.nix
@@ -8,8 +8,8 @@ let
   cfg = config.services.evremap;
   format = pkgs.formats.toml { };
 
-  key = lib.types.strMatching "KEY_[[:upper:]]+" // {
-    description = "key ID prefixed with KEY_";
+  key = lib.types.strMatching "(BTN|KEY)_[[:upper:]]+" // {
+    description = "key ID prefixed with BTN_ or KEY_";
   };
 
   mkKeyOption =
