From: "0poss" <67114640+0poss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [chemistry/jmol] Invalid src hash
Date: Fri, 26 Jul 2024 09:25:37 +0000
Message-ID: <330126.patch.eaa28fafe4bd@nixpkgs.nixlore.dev>
In-Reply-To: <330126@nixpkgs.nixlore.dev>
References: <330126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330126/commits/eaa28fafe4bdec4483f366d92b0c9a62112dde24
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building the package in unstable, I got:
```
error: hash mismatch in fixed-output derivation '/nix/store/3h7dxhp7zbgcw5pqx1w1x61mr5nhgpa6-Jmol-16.2.19-binary.tar.gz.drv':
         specified: sha256-Lpy5A7TWxSrBeGSsp+HlEXDrbkB840QZlvIeop6YUTw=
            got:    sha256-uOPRdTmEbU376G7a7om5UpBjemkN170PwGCskJY41HE=
```
---
 pkgs/applications/science/chemistry/jmol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/jmol/default.nix b/pkgs/applications/science/chemistry/jmol/default.nix
index 8bdd3f4b5da6..3e9cd1aaeaa6 100644
--- a/pkgs/applications/science/chemistry/jmol/default.nix
+++ b/pkgs/applications/science/chemistry/jmol/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     baseVersion = "${lib.versions.major version}.${lib.versions.minor version}";
   in fetchurl {
     url = "mirror://sourceforge/jmol/Jmol/Version%20${baseVersion}/Jmol%20${version}/Jmol-${version}-binary.tar.gz";
-    hash = "sha256-Lpy5A7TWxSrBeGSsp+HlEXDrbkB840QZlvIeop6YUTw=";
+    hash = "sha256-uOPRdTmEbU376G7a7om5UpBjemkN170PwGCskJY41HE=";
   };
 
   patchPhase = ''
