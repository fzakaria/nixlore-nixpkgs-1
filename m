From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] beautysh: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:27 +0000
Message-ID: <295499.patch.652bd8a1d659@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/652bd8a1d659ba451755e9072e815cb6acfcdfa6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beautysh/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/be/beautysh/package.nix

diff --git a/pkgs/by-name/be/beautysh/package.nix b/pkgs/by-name/be/beautysh/package.nix
new file mode 100644
index 000000000000..d427ef28b037
--- /dev/null
+++ b/pkgs/by-name/be/beautysh/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication beautysh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e8c7de774b3..c719a3e7c33e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4289,8 +4289,6 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
-  beautysh = with python3.pkgs; toPythonApplication beautysh;
-
   bc = callPackage ../tools/misc/bc { };
 
   gavin-bc = callPackage ../tools/misc/gavin-bc { };
