From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mk-python-derivation: fix config.doCheckByDefault being ignored
Date: Sat, 30 Mar 2024 22:50:22 +0000
Message-ID: <300338.patch.6cf531489895@nixpkgs.nixlore.dev>
In-Reply-To: <300338@nixpkgs.nixlore.dev>
References: <300338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300338/commits/6cf531489895d0a5ba5c7b68a7f7a89bf2f120c5
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4c45d9603be8..b3c609fc2325 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -309,7 +309,7 @@ let
 
     # Python packages don't have a checkPhase, only an installCheckPhase
     doCheck = false;
-    doInstallCheck = attrs.doCheck or true;
+    doInstallCheck = doCheck;
     nativeInstallCheckInputs = [
     ] ++ optionals (format' == "setuptools") [
       # Longer-term we should get rid of this and require
