From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liboqs: 0.11.0 -> 0.12.0, add nix-update-script
Date: Sun, 19 Jan 2025 20:47:38 +0000
Message-ID: <375151.patch.ba62305ec992@nixpkgs.nixlore.dev>
In-Reply-To: <375151@nixpkgs.nixlore.dev>
References: <375151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375151/commits/ba62305ec9925e2a002ed08f1abac11f7202f419
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboqs/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liboqs/package.nix b/pkgs/by-name/li/liboqs/package.nix
index ac45816ce2e9..09722df40864 100644
--- a/pkgs/by-name/li/liboqs/package.nix
+++ b/pkgs/by-name/li/liboqs/package.nix
@@ -6,17 +6,18 @@
   openssl,
   fetchpatch,
   enableStatic ? stdenv.hostPlatform.isStatic,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liboqs";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "open-quantum-safe";
     repo = "liboqs";
     rev = finalAttrs.version;
-    hash = "sha256-+Gx1JPrJoeMix9DIF0rJQTivxN1lgaCIYFvJ1pnYZzM=";
+    hash = "sha256-ngjN1JdmnvMn+UXJeCiBwF1Uf7kTOjHVBL99xzoZVFY=";
   };
 
   patches = [
@@ -46,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "C library for prototyping and experimenting with quantum-resistant cryptography";
     homepage = "https://openquantumsafe.org";
