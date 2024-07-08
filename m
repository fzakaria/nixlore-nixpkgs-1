From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia.withPackages: don't precompile by default if setDefaultDepot=true
Date: Mon, 08 Jul 2024 00:52:55 +0000
Message-ID: <325385.patch.b6294de05dd5@nixpkgs.nixlore.dev>
In-Reply-To: <325385@nixpkgs.nixlore.dev>
References: <325385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325385/commits/b6294de05dd50f2fb3889623529e5dd8bc32d52f
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 10db44717864..7f650bdf76ef 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -23,8 +23,8 @@
 
 # Other overridable arguments
 , extraLibs ? []
-, precompile ? true
 , setDefaultDepot ? true
+, precompile ? !setDefaultDepot # There's no point precompiling if a separate depot is used
 , makeWrapperArgs ? ""
 , packageOverrides ? {}
 , makeTransitiveDependenciesImportable ? false # Used to support symbol indexing
