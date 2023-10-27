From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/48] substituteAll: don't pass `meta` to `env`
Date: Fri, 27 Oct 2023 11:34:15 +0000
Message-ID: <263773.patch.6054d145cfd0@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/6054d145cfd02fb0892e79ff18fa3ffd96b5a475
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/substitute/substitute-all.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index 620f025db3ea..c85b673bb539 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -9,5 +9,5 @@ stdenvNoCC.mkDerivation {
   inherit (args) src;
   preferLocalBuild = true;
   allowSubstitutes = false;
-  env = removeAttrs args ["name" "src"];
+  env = removeAttrs args ["name" "src" "meta"];
 }
