From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensordict: fix hash
Date: Thu, 01 May 2025 10:05:53 +0000
Message-ID: <403266.patch.1854b18356c5@nixpkgs.nixlore.dev>
In-Reply-To: <403266@nixpkgs.nixlore.dev>
References: <403266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403266/commits/1854b18356c5a75f51c0eadffee5134e926a0819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensordict/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index 218ae2bb3456..0e4e6ffdc718 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -34,17 +34,9 @@ buildPythonPackage rec {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${version}";
-    hash = "sha256-ZYuu1vKhC5Yi9m3EsPUhA9OXHjmHafUJRCDnQIu5kFk=";
+    hash = "sha256-yEwuCsIKNHQf8iCSB38R8mJXvdOi0+MeNk9M9+jWfxU=";
   };
 
-  # TODO: remove at next release
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        'version = "0.8.0"' \
-        'version = "0.8.1"'
-  '';
-
   build-system = [
     pybind11
     setuptools
