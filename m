From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmbootstrap: fix darwin build
Date: Fri, 23 Aug 2024 14:03:41 +0000
Message-ID: <336786.patch.380e272be17e@nixpkgs.nixlore.dev>
In-Reply-To: <336786@nixpkgs.nixlore.dev>
References: <336786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336786/commits/380e272be17ed762c5a6a5d4783c31ddd4fce7a6
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmbootstrap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 666f12396681..a1c3717c2188 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -26,9 +26,12 @@ python3Packages.buildPythonApplication rec {
   # Tests depend on sudo
   doCheck = stdenv.isLinux;
 
+  build-system = [
+    python3Packages.setuptools
+  ];
+
   nativeCheckInputs = [
     python3Packages.pytestCheckHook
-    python3Packages.setuptools
     git
     openssl
     ps
