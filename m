From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ntirpc: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:17:48 +0000
Message-ID: <601000.patch.81843f076588@nixpkgs.nixlore.dev>
In-Reply-To: <601000@nixpkgs.nixlore.dev>
References: <601000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601000/commits/81843f0765888ddb47627afbddf6fd04ec396f42
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntirpc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index 899aa70125ce..d77d956e8f44 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
       "/etc/netconfig" "$out/etc/netconfig"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     krb5
@@ -48,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    "-DKRB5_C_CONFIG=${lib.getDev krb5}/bin/krb5-config"
     "-DUSE_MONITORING=ON"
     "-DUSE_RPC_RDMA=ON"
     "-DUSE_TLS=ON"
