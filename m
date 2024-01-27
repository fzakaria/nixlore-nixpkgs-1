From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcad: fix build on aarch64-darwin
Date: Sat, 27 Jan 2024 18:55:54 +0000
Message-ID: <284316.patch.c037e27389a3@nixpkgs.nixlore.dev>
In-Reply-To: <284316@nixpkgs.nixlore.dev>
References: <284316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284316/commits/c037e27389a3c376ec2dc6d9cf1db2a90b42ed53
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qcad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
index 9a560934a253..cf5b9838f16f 100644
--- a/pkgs/applications/misc/qcad/default.nix
+++ b/pkgs/applications/misc/qcad/default.nix
@@ -65,6 +65,8 @@ mkDerivation rec {
     "MUPARSER_DIR=${muparser}"
     "INSTALLROOT=$(out)"
     "BOOST_DIR=${boost.dev}"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "QMAKE_CXXFLAGS+=-std=c++14"
   ];
 
   qtWrapperArgs =
