From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moltenvk: fix build on staging-next
Date: Fri, 04 Oct 2024 02:15:41 +0000
Message-ID: <346300.patch.9776002fd7f7@nixpkgs.nixlore.dev>
In-Reply-To: <346300@nixpkgs.nixlore.dev>
References: <346300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346300/commits/9776002fd7f70d4923a8e6279f315d5fdb801bb1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/342459 changed glslang to build
shared libraries, which breaks the MoltenVK build. Drop the static
libraries and link only glslang.
---
 pkgs/os-specific/darwin/moltenvk/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
index 65e8d93f41aa..43ede5f950c5 100644
--- a/pkgs/os-specific/darwin/moltenvk/default.nix
+++ b/pkgs/os-specific/darwin/moltenvk/default.nix
@@ -107,10 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   env.NIX_LDFLAGS = toString [
-    "-lMachineIndependent"
-    "-lGenericCodeGen"
     "-lglslang"
-    "-lOSDependent"
     "-lSPIRV"
     "-lSPIRV-Tools"
     "-lSPIRV-Tools-opt"
