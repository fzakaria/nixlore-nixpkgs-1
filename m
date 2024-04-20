From: "samlich" <1349989+samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pymol: remove no longer needed `disableHardening`
Date: Sat, 20 Apr 2024 04:53:57 +0000
Message-ID: <305464.patch.472ce9672efe@nixpkgs.nixlore.dev>
In-Reply-To: <305464@nixpkgs.nixlore.dev>
References: <305464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305464/commits/472ce9672efe95641c2786f713bde169de2eb4a9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/pymol/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
index 63ee52c6ed41..1733ba2f236c 100644
--- a/pkgs/applications/science/chemistry/pymol/default.nix
+++ b/pkgs/applications/science/chemistry/pymol/default.nix
@@ -60,7 +60,6 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
   buildInputs = [ python3Packages.numpy python3Packages.pyqt5 glew glm libpng libxml2 freetype msgpack netcdf ];
   env.NIX_CFLAGS_COMPILE = "-I ${libxml2.dev}/include/libxml2";
-  hardeningDisable = [ "format" ];
 
   postInstall = with python3Packages; ''
     wrapProgram $out/bin/pymol \
