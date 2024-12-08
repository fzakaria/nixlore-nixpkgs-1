From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: fix fhsenv version
Date: Sun, 08 Dec 2024 11:15:12 +0000
Message-ID: <363170.patch.33acffb9dac4@nixpkgs.nixlore.dev>
In-Reply-To: <363170@nixpkgs.nixlore.dev>
References: <363170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363170/commits/33acffb9dac44a28c2f518f8cedbc809337c503c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index e15ba4bf023f..a194dac3b18b 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -45,7 +45,8 @@ let
   };
 
   typoraFHS = buildFHSEnv {
-    name = "typora-fhs";
+    pname = "typora-fhs";
+    inherit version;
     targetPkgs = pkgs: (with pkgs; [
       typoraBase
       udev
