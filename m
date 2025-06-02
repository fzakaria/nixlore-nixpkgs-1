From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/99] python313Packages.labelbox: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:08 +0000
Message-ID: <413119.patch.a3ddfe027e8a@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/a3ddfe027e8ac25f08665c61717e689558c6ed8a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labelbox/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index 0c0737abdead..6565180a4b0d 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -48,11 +48,6 @@ let
 
     build-system = [ hatchling ];
 
-    postPatch = ''
-      substituteInPlace pyproject.toml \
-        --replace "--durations=20 --cov=lbox.example" "--durations=20"
-    '';
-
     dependencies = [
       google-api-core
       requests
@@ -60,6 +55,7 @@ let
 
     nativeCheckInputs = [
       pytestCheckHook
+      pytest-cov-stub
     ];
 
     doCheck = true;
