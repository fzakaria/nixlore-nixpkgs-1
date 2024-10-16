From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPlatform.cargoBuildHook: set default cargoBuildType
Date: Wed, 16 Oct 2024 15:31:33 +0000
Message-ID: <349068.patch.3c2607a1b841@nixpkgs.nixlore.dev>
In-Reply-To: <349068@nixpkgs.nixlore.dev>
References: <349068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349068/commits/3c2607a1b84156da6e2ec5db771fa7941af00da2
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is important when reusing cargoBuildHook outside buildRustPackage
(e.g. in buildPythonPackage)
---
 pkgs/build-support/rust/hooks/cargo-build-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 749ebed8b01b..fe9e70972d2d 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -23,8 +23,8 @@ cargoBuildHook() {
         "--offline"
     )
 
-    if [ "${cargoBuildType}" != "debug" ]; then
-        flagsArray+=("--profile" "${cargoBuildType}")
+    if [ "${cargoBuildType:-release}" != "debug" ]; then
+        flagsArray+=("--profile" "${cargoBuildType:-release}")
     fi
 
     if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
