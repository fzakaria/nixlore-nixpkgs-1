From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todiff: remove
Date: Sat, 25 Jan 2025 12:00:16 +0000
Message-ID: <376673.patch.9ddf89f08e48@nixpkgs.nixlore.dev>
In-Reply-To: <376673@nixpkgs.nixlore.dev>
References: <376673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376673/commits/9ddf89f08e48d794620f65b3174c2f821e147044
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 years since the last upstream commit.
---
 pkgs/by-name/to/todiff/package.nix | 28 ----------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/to/todiff/package.nix

diff --git a/pkgs/by-name/to/todiff/package.nix b/pkgs/by-name/to/todiff/package.nix
deleted file mode 100644
index 08af4224fd1e..000000000000
--- a/pkgs/by-name/to/todiff/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "todiff";
-  version = "0.6.1";
-
-  src = fetchFromGitHub {
-    owner = "Ekleog";
-    repo = "todiff";
-    rev = version;
-    hash = "sha256-leXAmurYjsM/DLe44kLvLwWAs183K96DsRMtrKZFG/g=";
-  };
-
-  cargoHash = "sha256-+YAi41A5lOhhz4O6lQ4u567OZj0Lhyyo2UvxPNgONm8=";
-
-  checkFeatures = [ "integration_tests" ];
-
-  meta = with lib; {
-    description = "Human-readable diff for todo.txt files";
-    homepage = "https://github.com/Ekleog/todiff";
-    maintainers = with maintainers; [ ekleog ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..bfb5d3e0fe93 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1360,6 +1360,7 @@ mapAliases {
   tix = tclPackages.tix; # Added 2024-10-02
   tkcvs = tkrev; # Added 2022-03-07
   tkimg = tclPackages.tkimg; # Added 2024-10-02
+  todiff = "'todiff' was removed due to lack of known users"; # Added 2025-01-25
   toil = throw "toil was removed as it was broken and requires obsolete versions of libraries"; # Added 2024-09-22
   tokodon = plasma5Packages.tokodon;
   tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
