From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vifm: enable parallel building
Date: Wed, 04 Jun 2025 20:11:20 +0000
Message-ID: <414039.patch.21a487c01a7d@nixpkgs.nixlore.dev>
In-Reply-To: <414039@nixpkgs.nixlore.dev>
References: <414039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414039/commits/21a487c01a7d900198e800f2dfb2b315ca09c15e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vifm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/vifm/package.nix b/pkgs/by-name/vi/vifm/package.nix
index 598732299bc1..3631d453f2ec 100644
--- a/pkgs/by-name/vi/vifm/package.nix
+++ b/pkgs/by-name/vi/vifm/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
     patchShebangs --build src/helpztags
   '';
 
+  enableParallelBuilding = true;
+
   postFixup =
     let
       path = lib.makeBinPath [
