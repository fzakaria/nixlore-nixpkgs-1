From: "RobWalt" <robwalter96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fix: place resulting files in right directories
Date: Fri, 26 Apr 2024 13:01:19 +0000
Message-ID: <306971.patch.fbea80013635@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971/commits/fbea80013635b8b7783824e64ee60aa04f59481c
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/energyplus/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
index 332016deb0c5..79fecd484369 100644
--- a/pkgs/by-name/en/energyplus/package.nix
+++ b/pkgs/by-name/en/energyplus/package.nix
@@ -22,9 +22,22 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  # this removes references to libenergyplus which are needed.
-  # At the time of writing this I don't know how else to solve this
-  dontFixup = true;
+  postInstall = ''
+    # binaries
+    mkdir -p $out/bin
+    # main binary that ships with the repo
+    cp $out/${pname}-${version} $out/bin/${pname}
+    # secondary utility binary shipping with the repo
+    cp $out/ConvertInputFormat-${version} $out/bin/ConvertInputFormat
+
+    # libraries
+    mkdir -p $out/lib
+    # put lib into the right spot so it can actually be found
+    cp $out/lib${pname}api.so.${version} $out/lib
+  '';
+
+  # this would remove references to libenergyplus from the binaries
+  dontPatchELF = true;
 
   meta = with lib; {
     description = "A whole building energy simulation program to model both energy consumption and water use";
