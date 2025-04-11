From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ethtool: enable parallel building
Date: Fri, 11 Apr 2025 05:42:14 +0000
Message-ID: <397871.patch.bd79983864ef@nixpkgs.nixlore.dev>
In-Reply-To: <397871@nixpkgs.nixlore.dev>
References: <397871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397871/commits/bd79983864ef1f1b7d7c5124d9ad00550f7bdf20
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethtool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/et/ethtool/package.nix b/pkgs/by-name/et/ethtool/package.nix
index 384a1f119c58..13b15abe5f2a 100644
--- a/pkgs/by-name/et/ethtool/package.nix
+++ b/pkgs/by-name/et/ethtool/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
     libmnl
   ];
 
+  enableParallelBuilding = true;
+
   passthru = {
     updateScript = writeScript "update-ethtool" ''
       #!/usr/bin/env nix-shell
