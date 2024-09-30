From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stdoutisatty: use cmakeFlags, not LD_LIBRARY_PATH
Date: Mon, 30 Sep 2024 17:40:08 +0000
Message-ID: <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
In-Reply-To: <345558@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558/commits/577ab4198e260a69cb45f2030189b5f5b96de70a
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/by-name/st/stdoutisatty/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
index de1e621ac3ed..f99476c57a9f 100644
--- a/pkgs/by-name/st/stdoutisatty/package.nix
+++ b/pkgs/by-name/st/stdoutisatty/package.nix
@@ -24,11 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
-  preFixup = ''
-    # necessary for dynamic loading of `lib/libstdoutisatty.so` at runtime
-    wrapProgram $out/bin/${finalAttrs.pname} \
-      --prefix LD_LIBRARY_PATH : "$out/lib"
-  '';
+  cmakeFlags = [
+    # must specify the full path to `libstdoutisatty.so` in the nix store
+    (lib.cmakeFeature "CMAKE_C_FLAGS" "-DLIB_FILE='\"${placeholder "out"}/lib/libstdoutisatty.so\"'")
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
