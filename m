From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catcli: drop
Date: Sat, 19 Apr 2025 01:37:58 +0000
Message-ID: <399917.patch.7c7410ff6af4@nixpkgs.nixlore.dev>
In-Reply-To: <399917@nixpkgs.nixlore.dev>
References: <399917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399917/commits/7c7410ff6af4bbc3323e93dc54ad52f176a66d00
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catcli/package.nix | 44 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ca/catcli/package.nix

diff --git a/pkgs/by-name/ca/catcli/package.nix b/pkgs/by-name/ca/catcli/package.nix
deleted file mode 100644
index 2e330b671508..000000000000
--- a/pkgs/by-name/ca/catcli/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "catcli";
-  version = "1.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "deadc0de6";
-    repo = pname;
-    tag = "v${version}";
-    hash = "sha256-dAt9NysH3q5YC+vO9XTnapBxFZmC4vWwJ8SxT9CzCQE=";
-  };
-
-  postPatch = "patchShebangs . ";
-
-  propagatedBuildInputs = with python3.pkgs; [
-    anytree
-    docopt
-    fusepy
-    pyfzf
-    types-docopt
-    cmd2
-    natsort
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "Command line catalog tool for your offline data";
-    mainProgram = "catcli";
-    homepage = "https://github.com/deadc0de6/catcli";
-    changelog = "https://github.com/deadc0de6/catcli/releases/tag/v${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ petersjt014 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ebd3a2b31f29..7769eeb5b1e7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -393,6 +393,7 @@ mapAliases {
   callPackage_i686 = pkgsi686Linux.callPackage;
   cargo-asm = throw "'cargo-asm' has been removed due to lack of upstream maintenance. Consider 'cargo-show-asm' as an alternative.";
   cask = emacs.pkgs.cask; # Added 2022-11-12
+  catcli = throw "catcli has been superseded by gocatcli"; # Added 2025-04-19
   canonicalize-jars-hook = stripJavaArchivesHook; # Added 2024-03-17
   cargo-deps = throw "cargo-deps has been removed as the repository is deleted"; # Added 2024-04-09
   cargo-espflash = espflash;
