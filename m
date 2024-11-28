From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_7: fix fhsenv version
Date: Thu, 28 Nov 2024 21:11:41 +0000
Message-ID: <359958.patch.543abba9d00b@nixpkgs.nixlore.dev>
In-Reply-To: <359958@nixpkgs.nixlore.dev>
References: <359958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359958/commits/543abba9d00b5fd02968f8218955a5a9b2c48ab2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/bazel/bazel_7/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index aa29308798c3..ba2a84127703 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -159,7 +159,8 @@ let
   };
 
   bazelFhs = buildFHSEnv {
-    name = "bazel";
+    pname = "bazel";
+    inherit version;
     targetPkgs = _: [ bazelBootstrap ];
     runScript = "bazel";
   };
