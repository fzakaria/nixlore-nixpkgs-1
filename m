From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgui: 1.90.6 -> 1.91.4
Date: Sat, 19 Oct 2024 23:22:28 +0000
Message-ID: <349885.patch.2676fb552f43@nixpkgs.nixlore.dev>
In-Reply-To: <349885@nixpkgs.nixlore.dev>
References: <349885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349885/commits/2676fb552f43df2b6cae9076797d72cc480ddd87
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocornut/imgui/releases/tag/v1.91.4
---
 pkgs/development/libraries/imgui/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
index 315a73171067..16f9976e2df5 100644
--- a/pkgs/development/libraries/imgui/default.nix
+++ b/pkgs/development/libraries/imgui/default.nix
@@ -58,7 +58,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "imgui";
-  version = "1.90.6";
+  version = "1.91.4";
   outputs = [
     # Note: no "dev" because vcpkg installs include/ and imgui-config.cmake
     # into different prefixes but expects the merged layout at import time
@@ -69,8 +69,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ocornut";
     repo = "imgui";
-    rev = "v${version}";
-    sha256 = "sha256-FSob6FPfg0tF0n72twA5/moLvEaB251BPkIDJUXhYbg=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";
   };
 
   cmakeRules = "${vcpkgSource}/ports/imgui";
