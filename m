From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] intel-undervolt: add nix-update-script
Date: Thu, 10 Jul 2025 16:00:37 +0000
Message-ID: <424087.patch.d363cd333936@nixpkgs.nixlore.dev>
In-Reply-To: <424087@nixpkgs.nixlore.dev>
References: <424087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424087/commits/d363cd333936043cc91b90e15e2a5dcc7ecb830a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-undervolt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intel-undervolt/package.nix b/pkgs/by-name/in/intel-undervolt/package.nix
index 9bee5bf14981..be472b4311c4 100644
--- a/pkgs/by-name/in/intel-undervolt/package.nix
+++ b/pkgs/by-name/in/intel-undervolt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Intel CPU undervolting and throttling configuration tool";
     homepage = "https://github.com/kitsunyan/intel-undervolt";
