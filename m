From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: only run service test on linux
Date: Tue, 13 Aug 2024 13:46:27 +0000
Message-ID: <334391.patch.57ce70f36182@nixpkgs.nixlore.dev>
In-Reply-To: <334391@nixpkgs.nixlore.dev>
References: <334391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334391/commits/57ce70f361820f01cb397e49870ef285c412336a
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin currently attempts to build the nixos test, but is unable to,
which causes the whole `passthru.tests` on darwin to fail.
---
 pkgs/by-name/ol/ollama/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index bb553922ec91..87a9a0af891a 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -213,7 +213,6 @@ goBuild (
     passthru.tests =
       {
         inherit ollama;
-        service = nixosTests.ollama;
         version = testers.testVersion {
           inherit version;
           package = ollama;
@@ -221,6 +220,7 @@ goBuild (
       }
       // lib.optionalAttrs stdenv.isLinux {
         inherit ollama-rocm ollama-cuda;
+        service = nixosTests.ollama;
         service-cuda = nixosTests.ollama-cuda;
         service-rocm = nixosTests.ollama-rocm;
       };
