From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ctypes-foreign: fix build with gcc-14
Date: Fri, 27 Dec 2024 18:30:50 +0000
Message-ID: <368607.patch.5c6e2c0a905d@nixpkgs.nixlore.dev>
In-Reply-To: <368607@nixpkgs.nixlore.dev>
References: <368607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368607/commits/5c6e2c0a905d7a2fa483fdee625c44f034e3f8d6
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ctypes/foreign.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ctypes/foreign.nix b/pkgs/development/ocaml-modules/ctypes/foreign.nix
index 1e082bff94dc..cb8f454e0e0c 100644
--- a/pkgs/development/ocaml-modules/ctypes/foreign.nix
+++ b/pkgs/development/ocaml-modules/ctypes/foreign.nix
@@ -24,6 +24,9 @@ buildDunePackage rec {
     lwt
   ];
 
+  # Fix build with gcc 14
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   meta = ctypes.meta // {
     description = "Dynamic access to foreign C libraries using Ctypes";
   };
