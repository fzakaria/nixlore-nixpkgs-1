From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luarocks-packages-updater: adress review
Date: Sat, 21 Sep 2024 21:25:20 +0000
Message-ID: <343584.patch.78010e91edf9@nixpkgs.nixlore.dev>
In-Reply-To: <343584@nixpkgs.nixlore.dev>
References: <343584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343584/commits/78010e91edf98dc577d7d0a1347d2faaaded2fdf
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luarocks-packages-updater/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/package.nix b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
index f3c51c251a27..0659cd25aaf8 100644
--- a/pkgs/by-name/lu/luarocks-packages-updater/package.nix
+++ b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
@@ -23,12 +23,11 @@ python3Packages.buildPythonApplication {
 
   src = lib.cleanSource ./.;
 
-  nativeBuildInputs = [
-    makeWrapper
+  build-system = [
     python3Packages.setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     python3Packages.gitpython
   ];
 
