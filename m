From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zammad: fix unpatched bash shebangs
Date: Sat, 12 Dec 2026 12:24:59 +0000
Message-ID: <601312.patch.d101d2593d41@nixpkgs.nixlore.dev>
In-Reply-To: <601312@nixpkgs.nixlore.dev>
References: <601312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601312/commits/d101d2593d4115e3232beec2f4626ce6a7ba0d6c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 9cc3ca48a241..51a2d510efd7 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchpatch,
   applyPatches,
+  bashNonInteractive,
   bundlerEnv,
   callPackage,
   procps,
@@ -66,6 +67,7 @@ stdenvNoCC.mkDerivation {
   inherit pname version src;
 
   buildInputs = [
+    bashNonInteractive
     rubyEnv
     rubyEnv.wrappedRuby
     rubyEnv.bundler
