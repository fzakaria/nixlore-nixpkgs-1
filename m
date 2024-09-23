From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow-lite: add distutils to fix build
Date: Mon, 23 Sep 2024 13:30:34 +0000
Message-ID: <343960.patch.0fe5cb7d2509@nixpkgs.nixlore.dev>
In-Reply-To: <343960@nixpkgs.nixlore.dev>
References: <343960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343960/commits/0fe5cb7d2509894754cafcb465a0b7888d44c543
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/tensorflow-lite/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
index 9f9405dec318..218b05b911e4 100644
--- a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
@@ -7,7 +7,7 @@
 let
   buildPlatform = stdenv.buildPlatform;
   hostPlatform = stdenv.hostPlatform;
-  pythonEnv = buildPackages.python3.withPackages (ps: [ ps.numpy ]);
+  pythonEnv = buildPackages.python3.withPackages (ps: with ps; [ distutils numpy ]);
   bazelDepsSha256ByBuildAndHost = {
     x86_64-linux = {
       x86_64-linux = "sha256-61qmnAB80syYhURWYJOiOnoGOtNa1pPkxfznrFScPAo=";
