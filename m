From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] fast-downward: remove unnecessary CC/CXX exports
Date: Sun, 26 May 2024 19:09:50 +0000
Message-ID: <314920.patch.e05e2b129b44@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/e05e2b129b44ac2df24b27f8602b33c66b05c8e1
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not needed now that we set CC/CXX to absolute paths.
---
 pkgs/applications/science/logic/fast-downward/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/science/logic/fast-downward/default.nix b/pkgs/applications/science/logic/fast-downward/default.nix
index c18a61046747..a6c6acfa581a 100644
--- a/pkgs/applications/science/logic/fast-downward/default.nix
+++ b/pkgs/applications/science/logic/fast-downward/default.nix
@@ -27,12 +27,6 @@ stdenv.mkDerivation rec {
     python build.py release
   '';
 
-  postPatch = ''
-    # Needed because the package tries to be too smart.
-    export CC="$(which $CC)"
-    export CXX="$(which $CXX)"
-  '';
-
   installPhase = ''
     install -Dm755 builds/release/bin/downward $out/libexec/fast-downward/downward
     cp -r builds/release/bin/translate $out/libexec/fast-downward/
