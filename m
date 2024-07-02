From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovn: fix ovn trying to create socket in nix store
Date: Tue, 02 Jul 2024 11:10:21 +0000
Message-ID: <324007.patch.05bf0573f2d1@nixpkgs.nixlore.dev>
In-Reply-To: <324007@nixpkgs.nixlore.dev>
References: <324007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324007/commits/05bf0573f2d184757e238f1df7dcbdf8c3b39974
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35cea338a5959a6aa9af183407826d59e0d5cd96)
---
 pkgs/by-name/ov/ovn/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/generic.nix b/pkgs/by-name/ov/ovn/generic.nix
index a584a9ce15f3..c3dbb8f145d9 100644
--- a/pkgs/by-name/ov/ovn/generic.nix
+++ b/pkgs/by-name/ov/ovn/generic.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation rec {
     popd
   '';
 
+  configureFlags = [
+    "--localstatedir=/var"
+  ];
+
   enableParallelBuilding = true;
 
   # disable tests due to networking issues and because individual tests can't be skipped easily
