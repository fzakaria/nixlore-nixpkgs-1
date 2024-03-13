From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] dot2tex: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:31 +0000
Message-ID: <295499.patch.1ad88f8b88c1@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/1ad88f8b88c1ad93ea30f70e845ba0f7c4ab0543
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dot2tex/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/do/dot2tex/package.nix

diff --git a/pkgs/by-name/do/dot2tex/package.nix b/pkgs/by-name/do/dot2tex/package.nix
new file mode 100644
index 000000000000..8a60e3f3f937
--- /dev/null
+++ b/pkgs/by-name/do/dot2tex/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication dot2tex
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2f0c60a1efd..ba8d6130d4c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18729,8 +18729,6 @@ with pkgs;
 
   dolt = callPackage ../servers/sql/dolt { };
 
-  dot2tex = with python3.pkgs; toPythonApplication dot2tex;
-
   doxygen = darwin.apple_sdk_11_0.callPackage ../development/tools/documentation/doxygen {
     qt5 = null;
     inherit (darwin.apple_sdk_11_0.frameworks) CoreServices;
