From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] geant4: add OpenGL.framework dependency on Darwin
Date: Wed, 21 Feb 2024 12:26:43 +0000
Message-ID: <290421.patch.6985b81d8dee@nixpkgs.nixlore.dev>
In-Reply-To: <290421@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421/commits/6985b81d8dee0f1c0797f85e581687c06d32ffbb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/geant4/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index de775d214675..c9e6b83d6c08 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -32,6 +32,7 @@
 , libGLU, libGL
 , libXext
 , libXmu
+, darwin
 
 # For enablePython
 , boost
@@ -98,7 +99,8 @@ stdenv.mkDerivation rec {
   buildInputs =
     lib.optionals enableOpenGLX11 [ libGLU libXext libXmu ]
     ++ lib.optionals enableInventor [ libXpm coin3d soxt motif ]
-    ++ lib.optionals enablePython [ boost_python python3 ];
+    ++ lib.optionals enablePython [ boost_python python3 ]
+    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.OpenGL ];
 
   propagatedBuildInputs = [ clhep expat xercesc zlib ]
     ++ lib.optionals enableOpenGLX11 [ libGL ]
