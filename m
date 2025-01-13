From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xilinx-bootgen: add updateScript to passthru
Date: Mon, 13 Jan 2025 18:44:56 +0000
Message-ID: <373523.patch.7fb6d5962d17@nixpkgs.nixlore.dev>
In-Reply-To: <373523@nixpkgs.nixlore.dev>
References: <373523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373523/commits/7fb6d5962d1712845c9a1915c4681892861ac8f9
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xilinx-bootgen/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xi/xilinx-bootgen/package.nix b/pkgs/by-name/xi/xilinx-bootgen/package.nix
index eb0bd3f025ca..e31981cc510f 100644
--- a/pkgs/by-name/xi/xilinx-bootgen/package.nix
+++ b/pkgs/by-name/xi/xilinx-bootgen/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   openssl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 bootgen $out/bin/bootgen
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Generate Boot Images for Xilinx Zynq and ZU+ SoCs";
     longDescription = ''
