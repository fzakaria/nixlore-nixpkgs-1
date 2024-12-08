From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] left4gore-bin: fix fhsenv version
Date: Sun, 08 Dec 2024 11:15:14 +0000
Message-ID: <363171.patch.82633832b8eb@nixpkgs.nixlore.dev>
In-Reply-To: <363171@nixpkgs.nixlore.dev>
References: <363171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363171/commits/82633832b8eb3d8c84763195536c18964d098ba1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/left4gore-bin/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/left4gore-bin/package.nix b/pkgs/by-name/le/left4gore-bin/package.nix
index c203d03ab13e..0379ce477f98 100644
--- a/pkgs/by-name/le/left4gore-bin/package.nix
+++ b/pkgs/by-name/le/left4gore-bin/package.nix
@@ -21,7 +21,8 @@ let
 
   # FHS env, as patchelf will not work
   env = buildFHSEnv {
-    name = "left4gore-env-${version}";
+    pname = "left4gore-env";
+    inherit version;
     targetPkgs = _: [ left4gore-unwrapped ];
     runScript = "left4gore";
   };
