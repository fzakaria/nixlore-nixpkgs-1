From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] viskores: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:50:08 +0000
Message-ID: <601282.patch.3034cd78ce58@nixpkgs.nixlore.dev>
In-Reply-To: <601282@nixpkgs.nixlore.dev>
References: <601282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601282/commits/3034cd78ce58f388ad437d0a531bd473a95ed0fe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viskores/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
index 6e48db339efb..89e1aca4b95c 100644
--- a/pkgs/by-name/vi/viskores/package.nix
+++ b/pkgs/by-name/vi/viskores/package.nix
@@ -22,10 +22,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fD0L+offvoeYa2yuJ828VRa4GA9/PiyXmxrFAei7u2w=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
-  ];
+  ]
+  # mpicc and mpiexec for CMake FindMPI
+  ++ lib.optional mpiSupport mpi;
 
   propagatedBuildInputs = [
     onetbb
