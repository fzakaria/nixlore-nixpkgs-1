From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] autoflake: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:24 +0000
Message-ID: <295499.patch.d85f6d056353@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/d85f6d056353bd24e1ef2ae2bfec55d9e6fd42a7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoflake/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/au/autoflake/package.nix

diff --git a/pkgs/by-name/au/autoflake/package.nix b/pkgs/by-name/au/autoflake/package.nix
new file mode 100644
index 000000000000..a36ef77e3b1c
--- /dev/null
+++ b/pkgs/by-name/au/autoflake/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication autoflake
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08a0b53d9800..6581df2eac70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3349,8 +3349,6 @@ with pkgs;
 
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
-  autoflake = with python3.pkgs; toPythonApplication autoflake;
-
   autospotting = callPackage ../applications/misc/autospotting { };
 
   avfs = callPackage ../tools/filesystems/avfs { };
