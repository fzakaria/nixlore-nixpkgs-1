From: "yanglsh" <yanglsh@shanghaitech.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tomlplusplus: alias for toml++
Date: Mon, 07 Apr 2025 15:30:40 +0000
Message-ID: <396842.patch.a0cf1b30dd82@nixpkgs.nixlore.dev>
In-Reply-To: <396842@nixpkgs.nixlore.dev>
References: <396842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396842/commits/a0cf1b30dd8252f8f429888776d0c306e9a49583
X-GitHub-Login: profetia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomlplusplus/package.nix | 34 ++++++++++++++++--------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index fe5069ccff6b..e77b6e673463 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -47,16 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     glibcLocales
   ];
 
-  mesonFlags =
-    if enableHeaderOnly then
-      [        
-        "-Dcompile_library=false"
-      ]
-    else
-      [
-        "-Dbuild_tests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
-        "-Dbuild_examples=true"
-      ];
+  mesonFlags = [
+    (lib.mesonBool "build_tests" (!enableHeaderOnly && finalAttrs.finalPackage.doCheck))
+    (lib.mesonBool "compile_library" (!enableHeaderOnly))
+    (lib.mesonBool "build_examples" (!enableHeaderOnly))
+  ];
 
   # almost all tests fail on Darwin with the following exception:
   # libc++abi: terminating due to uncaught exception of type std::runtime_error: collate_byname<char>::collate_byname failed to construct for
@@ -69,12 +64,29 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  # alias tomlplusplus as some packages like xmake expect toml++ to be the name of the library
+  postInstall =
+    let
+      libDir = if enableHeaderOnly then "share" else "lib";
+    in
+    ''
+      cat > $out/${libDir}/pkgconfig/toml++.pc <<EOF
+      Name: toml++
+      Description: Alias for tomlplusplus
+      Version: ${finalAttrs.version}
+      Requires: tomlplusplus
+      EOF
+    '';
+
   meta = with lib; {
     homepage = "https://github.com/marzer/tomlplusplus";
     description = "Header-only TOML config file parser and serializer for C++17";
     license = licenses.mit;
     maintainers = with maintainers; [ Scrumplex ];
-    pkgConfigModules = [ "tomlplusplus" ];
+    pkgConfigModules = [
+      "tomlplusplus"
+      "toml++"
+    ];
     platforms = platforms.unix;
   };
 })
