From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] python3Packages.cpycppyy: Migrate make and cmake to postBuild
Date: Tue, 28 Jan 2025 10:32:44 +0000
Message-ID: <377524.patch.82d32c442998@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/82d32c442998d5dc08e70283a35f883cf1d2bb36
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpycppyy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
index dd406960d06d..bd0bc86e1bf4 100644
--- a/pkgs/development/python-modules/cpycppyy/default.nix
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -55,9 +55,12 @@ buildPythonPackage rec {
     "--no-deps"
   ];
 
-  postInstall = ''
+  postBuild = ''
     cmake ./
     make
+  '';
+
+  postInstall = ''
     cp libcppyy.so $out/${python3.sitePackages}/
   '';
 
