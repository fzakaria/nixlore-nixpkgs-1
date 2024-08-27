From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.soapysdr: unpin swig
Date: Tue, 27 Aug 2024 04:35:36 +0000
Message-ID: <337626.patch.5ac1c03aceb9@nixpkgs.nixlore.dev>
In-Reply-To: <337626@nixpkgs.nixlore.dev>
References: <337626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337626/commits/5ac1c03aceb9b883c7481c996ce92ba8872d119e
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapysdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index 43e110b1ae3f..68d30ab73cfb 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -10,7 +10,7 @@
   ncurses,
   usePython ? false,
   python ? null,
-  swig3,
+  swig,
   extraPackages ? [ ],
   buildPackages,
   testers,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals usePython [
       python
-      swig3
+      swig
     ];
 
   propagatedBuildInputs = lib.optionals usePython [ python.pkgs.numpy ];
