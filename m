From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: fix fhsenv version
Date: Sun, 08 Dec 2024 11:05:21 +0000
Message-ID: <363161.patch.bff23669cfa3@nixpkgs.nixlore.dev>
In-Reply-To: <363161@nixpkgs.nixlore.dev>
References: <363161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363161/commits/bff23669cfa3e5009046ec93fecb0cd397ad4303
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unityhub/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index d7d2bd2c2a8c..d875c176b910 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
   ];
 
   fhsEnv = buildFHSEnv {
-    name = "${pname}-fhs-env";
+    pname = "${pname}-fhs-env";
+    inherit version;
     runScript = "";
 
     targetPkgs = pkgs: with pkgs; [
