From: "teto sse" <doctor-fakeemail@novadiscovery.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.nlua: disable patchShebangAuto
Date: Sat, 06 Apr 2024 16:47:59 +0000
Message-ID: <302147.patch.dc405305731f@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147/commits/dc405305731f506c80f44f3079cd2e55ebde4740
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the automatic shebang patch adds a -l in the shebang which nlua picks up and aborts saying it doesn't accept -l
---
 pkgs/development/lua-modules/overrides.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 31ff2e6e3c58..ce17a6f89ef3 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -480,7 +480,6 @@ in
     };
   });
 
-
   plenary-nvim = prev.plenary-nvim.overrideAttrs (oa: {
     postPatch = ''
       sed -Ei lua/plenary/curl.lua \
@@ -585,6 +584,15 @@ in
     };
   });
 
+  nlua = prev.nlua.overrideAttrs(oa: {
+
+    # patchShebang removes the nvim in nlua's shebang so we hardcode one
+    postFixup = ''
+      sed -i -e "1 s|.*|#\!${coreutils}/bin/env -S ${neovim-unwrapped}/bin/nvim -l|" "$out/bin/nlua"
+      '';
+    dontPatchShebangs = true;
+  });
+
   rapidjson = prev.rapidjson.overrideAttrs (oa: {
     preBuild = ''
       sed -i '/set(CMAKE_CXX_FLAGS/d' CMakeLists.txt
