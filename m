From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lammps: build shared libs
Date: Sun, 18 Aug 2024 12:47:54 +0000
Message-ID: <335598.patch.03d44579fba9@nixpkgs.nixlore.dev>
In-Reply-To: <335598@nixpkgs.nixlore.dev>
References: <335598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335598/commits/03d44579fba974e35f694e4c34242024e3900e7d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/molecular-dynamics/lammps/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
index 0288664dca3b..56db78963239 100644
--- a/pkgs/applications/science/molecular-dynamics/lammps/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit extraBuildInputs;
   };
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
   ]
   ++ (builtins.map (p: "-DPKG_${p}=ON") (builtins.attrNames (lib.filterAttrs (n: v: v) packages)))
   ++ (lib.mapAttrsToList (n: v: "-D${n}=${v}") extraCmakeFlags)
