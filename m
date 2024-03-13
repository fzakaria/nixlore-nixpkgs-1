From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] actdiag: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:21 +0000
Message-ID: <295499.patch.4caffc390222@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/4caffc390222803762b50de2de8b940486744b5a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actdiag/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ac/actdiag/package.nix

diff --git a/pkgs/by-name/ac/actdiag/package.nix b/pkgs/by-name/ac/actdiag/package.nix
new file mode 100644
index 000000000000..fb0a7829f853
--- /dev/null
+++ b/pkgs/by-name/ac/actdiag/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication actdiag
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 572dc0af711a..d66422d9b142 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1553,8 +1553,6 @@ with pkgs;
 
   act = callPackage ../development/tools/misc/act { };
 
-  actdiag = with python3.pkgs; toPythonApplication actdiag;
-
   actkbd = callPackage ../tools/system/actkbd { };
 
   adafruit-ampy = callPackage ../tools/misc/adafruit-ampy { };
