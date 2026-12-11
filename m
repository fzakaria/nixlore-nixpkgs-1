From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nfs-ganesha: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:17:47 +0000
Message-ID: <601000.patch.31c8d28fa0af@nixpkgs.nixlore.dev>
In-Reply-To: <601000@nixpkgs.nixlore.dev>
References: <601000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601000/commits/31c8d28fa0af937651400fb29e1f34487ce62a13
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 316e2366cdbf..e6e925c81521 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DUSE_NFS_RDMA=ON"
     "-DUSE_TLS=ON"
     "-DUSE_QOS=ON"
+    "-DKRB5_C_CONFIG=${lib.getExe' (lib.getDev krb5) "krb5-config"}"
   ]
   ++ lib.optionals useCeph [
     "-DUSE_RADOS_RECOV=ON"
@@ -74,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DDBUS_LIBRARIES=dbus-1"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
