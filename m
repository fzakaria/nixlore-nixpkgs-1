From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] androguard: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:22 +0000
Message-ID: <295499.patch.16fc5dbcec06@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/16fc5dbcec0627a8eb49c453009d00986e966750
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/androguard/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix        | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/an/androguard/package.nix

diff --git a/pkgs/by-name/an/androguard/package.nix b/pkgs/by-name/an/androguard/package.nix
new file mode 100644
index 000000000000..fc5461e27d86
--- /dev/null
+++ b/pkgs/by-name/an/androguard/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication androguard
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d66422d9b142..aa297084ee49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28445,8 +28445,6 @@ with pkgs;
 
   andika = callPackage ../data/fonts/andika { };
 
-  androguard = with python3.pkgs; toPythonApplication androguard;
-
   android-udev-rules = callPackage ../os-specific/linux/android-udev-rules { };
 
   andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
