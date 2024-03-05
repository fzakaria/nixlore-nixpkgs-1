From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] blender: remove unnecessary explicit libstdc addition to rpath
Date: Tue, 05 Mar 2024 14:22:56 +0000
Message-ID: <293514.patch.6d234d9d5e7c@nixpkgs.nixlore.dev>
In-Reply-To: <293514@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514/commits/6d234d9d5e7c58ca479f8ddfa0f52171140a9d8e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to no longer be necessary, I can successfully build with
cudaSupport and perform a CUDA and OptiX render.
---
 pkgs/applications/misc/blender/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 0515866226f4..c468341df51e 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -291,10 +291,6 @@ stdenv.mkDerivation (finalAttrs: {
       ps.zstandard
     ];
 
-  # Since some dependencies are built with gcc 6, we need gcc 6's
-  # libstdc++ in our RPATH. Sigh.
-  NIX_LDFLAGS = lib.optionalString cudaSupport "-rpath ${stdenv.cc.cc.lib}/lib";
-
   blenderExecutable =
     placeholder "out"
     + (if stdenv.isDarwin then "/Applications/Blender.app/Contents/MacOS/Blender" else "/bin/blender");
