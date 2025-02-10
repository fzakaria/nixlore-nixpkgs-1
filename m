From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] influxdb2: remove "v" prefix from version in libflux
Date: Mon, 10 Feb 2025 21:28:19 +0000
Message-ID: <380998.patch.fc024b25c5f0@nixpkgs.nixlore.dev>
In-Reply-To: <380998@nixpkgs.nixlore.dev>
References: <380998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380998/commits/fc024b25c5f0f617aabee11e62cb35359545ec5f
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version string must start with a digit per nixpkgs versioning guidelines.
---
 pkgs/servers/nosql/influxdb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
index 7fcb072926f6..c90a77f4af36 100644
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ b/pkgs/servers/nosql/influxdb2/default.nix
@@ -32,7 +32,7 @@ let
 
   flux = rustPlatform.buildRustPackage {
     pname = "libflux";
-    version = "v${libflux_version}";
+    version = libflux_version;
     src = fetchFromGitHub {
       owner = "influxdata";
       repo = "flux";
