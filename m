From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fstar: propagate build inputs
Date: Fri, 22 Dec 2023 00:20:45 +0000
Message-ID: <275924.patch.45aaf1f2adf8@nixpkgs.nixlore.dev>
In-Reply-To: <275924@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924/commits/45aaf1f2adf8c3424dd8555782114fe22d4c8a76
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fstar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
index 86f96fbf71ab..92c6c6655efa 100644
--- a/pkgs/development/compilers/fstar/default.nix
+++ b/pkgs/development/compilers/fstar/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation {
     removeReferencesTo
   ];
 
+  propagatedBuildInputs = fstarDune.buildInputs;
+
   dontBuild = true;
 
   installPhase = ''
