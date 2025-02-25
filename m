From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] otb: compile with -fpermissive
Date: Tue, 25 Feb 2025 18:36:08 +0000
Message-ID: <385080.patch.70fb9fbe0324@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080/commits/70fb9fbe0324d82d729fe06583c9747a149c2156
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
index b30b092ae6c6..e3d11af91f46 100644
--- a/pkgs/by-name/ot/otb/package.nix
+++ b/pkgs/by-name/ot/otb/package.nix
@@ -264,6 +264,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "OTB_USE_FFTW" enableFFTW)
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+
   propagatedBuildInputs =
     [
       boost
