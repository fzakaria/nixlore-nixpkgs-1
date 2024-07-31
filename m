From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.ipytablewidgets: use relaxBuildSystemRequiresHook
Date: Wed, 31 Jul 2024 15:02:20 +0000
Message-ID: <331315.patch.50f0e9fbe16d@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315/commits/50f0e9fbe16dff84e7c8b9d895b8dcb8aec88f78
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipytablewidgets/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ipytablewidgets/default.nix b/pkgs/development/python-modules/ipytablewidgets/default.nix
index 0f54bb310567..fc97005bdc32 100644
--- a/pkgs/development/python-modules/ipytablewidgets/default.nix
+++ b/pkgs/development/python-modules/ipytablewidgets/default.nix
@@ -31,11 +31,7 @@ buildPythonPackage rec {
   # Opened https://github.com/progressivis/ipytablewidgets/issues/3 to ask if
   # jupyterlab can be updated upstream. (From commits, it looks like it was
   # set to this version on purpose.) In the meantime, the build still works.
-  #
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'jupyterlab>=3.0.0,<3.7' 'jupyterlab>=3.0.0'
-  '';
+  relaxBuildSystem = [ "jupyterlab" ];
 
   nativeBuildInputs = [
     jupyter-packaging
