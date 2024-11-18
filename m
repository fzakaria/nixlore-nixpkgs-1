From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardinal: use suffix instead of prefix in wrapProgram
Date: Mon, 18 Nov 2024 17:52:49 +0000
Message-ID: <357036.patch.9afde02c5a1a@nixpkgs.nixlore.dev>
In-Reply-To: <357036@nixpkgs.nixlore.dev>
References: <357036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357036/commits/9afde02c5a1a5d46fcefe7d35a839da20caf13bb
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardinal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index 74c7708a0588..2ce2688e967b 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -72,10 +72,10 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/Cardinal \
-    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
+    --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
 
     wrapProgram $out/bin/CardinalMini \
-    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
+    --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
 
     # this doesn't work and is mainly just a test tool for the developers anyway.
     rm -f $out/bin/CardinalNative
