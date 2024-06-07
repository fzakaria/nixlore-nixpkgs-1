From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/39] explain SSL_CA_ROOTS setting
Date: Fri, 07 Jun 2024 04:07:14 +0000
Message-ID: <317900.patch.8655184077ac@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/8655184077ac2bf7baaf382db70f3ee0bdbbaa24
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index b53b6c3c452c..13038c282256 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -97,6 +97,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # Julia build complains about the built-in SSL certs during its
+  # attempt to read the Julia package registry
   env.JULIA_SSL_CA_ROOTS_PATH = "";
 
   meta = with lib; {
