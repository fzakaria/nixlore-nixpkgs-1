From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nfs-utils: enable PIE hardening
Date: Wed, 28 May 2025 23:27:10 +0000
Message-ID: <411916.patch.c91f1704e03d@nixpkgs.nixlore.dev>
In-Reply-To: <411916@nixpkgs.nixlore.dev>
References: <411916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411916/commits/c91f1704e03dd461d8fb072a5b0e5b3cadaee060
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 532f87fecf11..f6ca45bec5c0 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  hardeningEnable = [ "pie" ];
+
   preConfigure = ''
     substituteInPlace configure \
       --replace '$dir/include/gssapi' ${lib.getDev libkrb5}/include/gssapi \
