From: "Bryan Bennett" <Bryan.Bennett@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.simplekv: Move dulwich to nativeCheckInputs
Date: Mon, 10 Mar 2025 19:59:21 +0000
Message-ID: <388796.patch.55fc5541738e@nixpkgs.nixlore.dev>
In-Reply-To: <388796@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796/commits/55fc5541738eda81a2876e5efa1a4001c4781a92
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplekv/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
index 364b7156ba5f..42d0ffa39a54 100644
--- a/pkgs/development/python-modules/simplekv/default.nix
+++ b/pkgs/development/python-modules/simplekv/default.nix
@@ -26,9 +26,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ dulwich ];
-
   nativeCheckInputs = [
+    dulwich
     mock
     pytestCheckHook
     six
