From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.openexr: fix build
Date: Sat, 12 Dec 2026 17:18:45 +0000
Message-ID: <601430.patch.74c8ee7f509e@nixpkgs.nixlore.dev>
In-Reply-To: <601430@nixpkgs.nixlore.dev>
References: <601430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601430/commits/74c8ee7f509ea5ce4e6e4a1ef08d67a689bae0f1
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openexr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
index 623d77a33671..b38254915b71 100644
--- a/pkgs/development/python-modules/openexr/default.nix
+++ b/pkgs/development/python-modules/openexr/default.nix
@@ -16,9 +16,9 @@ buildPythonPackage {
   inherit (pkgs.openexr) version src;
   pyproject = true;
 
+  # for some reason pythonRelaxDeps has no effect
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "==" ">="
+    sed -i 's/==[^"]*"/"/g' pyproject.toml
   '';
 
   cmakeFlags = [
