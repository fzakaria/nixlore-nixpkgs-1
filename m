From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3: disable static darwin builds
Date: Wed, 02 Apr 2025 07:11:57 +0000
Message-ID: <395401.patch.5bf39d5b4145@nixpkgs.nixlore.dev>
In-Reply-To: <395401@nixpkgs.nixlore.dev>
References: <395401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395401/commits/5bf39d5b414518cfa543d69f37c8a938260f1df7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 977dd577fc90..6d0ea709e46e 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -815,7 +815,12 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.linux ++ platforms.darwin ++ platforms.windows ++ platforms.freebsd;
     mainProgram = executable;
     maintainers = lib.teams.python.members;
+    # static build on x86_64-darwin/aarch64-darwin breaks with:
+    # configure: error: C compiler cannot create executables
+
     # mingw patches only apply to Python 3.11 currently
-    broken = (lib.versions.minor version) != "11" && stdenv.hostPlatform.isWindows;
+    broken =
+      (lib.versions.minor version != "11" && stdenv.hostPlatform.isWindows)
+      || (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isDarwin);
   };
 })
