From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] ansi2html: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:23 +0000
Message-ID: <295499.patch.352a554a5c54@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/352a554a5c549d101740f1ea3e08a475169295a6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansi2html/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/an/ansi2html/package.nix

diff --git a/pkgs/by-name/an/ansi2html/package.nix b/pkgs/by-name/an/ansi2html/package.nix
new file mode 100644
index 000000000000..529a315e1c4b
--- /dev/null
+++ b/pkgs/by-name/an/ansi2html/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication ansi2html
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa297084ee49..08a0b53d9800 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20176,8 +20176,6 @@ with pkgs;
 
   amrwb = callPackage ../development/libraries/amrwb { };
 
-  ansi2html = with python3.pkgs; toPythonApplication ansi2html;
-
   antic = callPackage ../development/libraries/antic { };
 
   anttweakbar = callPackage ../development/libraries/AntTweakBar { };
