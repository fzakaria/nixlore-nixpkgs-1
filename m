From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmikmod: enable parallel building
Date: Sat, 17 May 2025 05:03:18 +0000
Message-ID: <407812.patch.67a13f12b091@nixpkgs.nixlore.dev>
In-Reply-To: <407812@nixpkgs.nixlore.dev>
References: <407812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407812/commits/67a13f12b091b0f340862c6dd68de9123a370561
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmikmod/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libmikmod/package.nix b/pkgs/by-name/li/libmikmod/package.nix
index f6b5bb8bcc6b..1294d5d8107e 100644
--- a/pkgs/by-name/li/libmikmod/package.nix
+++ b/pkgs/by-name/li/libmikmod/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = optionalString stdenv.hostPlatform.isLinux "-lasound";
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     moveToOutput bin/libmikmod-config "$dev"
   '';
