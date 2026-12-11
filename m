From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: grant SystemAppearance through impure host deps
Date: Fri, 11 Dec 2026 20:22:45 +0000
Message-ID: <601008.patch.0a3c0a67897a@nixpkgs.nixlore.dev>
In-Reply-To: <601008@nixpkgs.nixlore.dev>
References: <601008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601008/commits/0a3c0a67897a04f57c07a82f23af6e9a5b1b75b7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 60247f87622f..72294969ff94 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -483,9 +483,7 @@ let
 
         strictDeps = true;
 
-        propagatedSandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
-          (allow file-read* (subpath "/System/Library/CoreServices/SystemAppearance.bundle"))
-        '';
+        __propagatedImpureHostDeps = [ "/System/Library/CoreServices/SystemAppearance.bundle" ];
 
         patches =
           lib.optionals (lib.versionOlder version "4.6") [
