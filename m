From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] biliass: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:28 +0000
Message-ID: <295499.patch.2b6cd8fb3b49@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/2b6cd8fb3b494fb8ad05bc7bb307628b8f213911
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biliass/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix     | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bi/biliass/package.nix

diff --git a/pkgs/by-name/bi/biliass/package.nix b/pkgs/by-name/bi/biliass/package.nix
new file mode 100644
index 000000000000..3e3135b438a9
--- /dev/null
+++ b/pkgs/by-name/bi/biliass/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication biliass
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c719a3e7c33e..f02a984216de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4328,8 +4328,6 @@ with pkgs;
 
   bicon = callPackage ../applications/misc/bicon { };
 
-  biliass = with python3.pkgs; toPythonApplication biliass;
-
   bilibili = callPackage ../applications/video/bilibili { };
 
   bindfs = callPackage ../tools/filesystems/bindfs { };
