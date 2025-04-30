From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tensordict: 0.8.0 -> 0.8.1
Date: Wed, 30 Apr 2025 14:28:04 +0000
Message-ID: <403068.patch.548048e7f115@nixpkgs.nixlore.dev>
In-Reply-To: <403068@nixpkgs.nixlore.dev>
References: <403068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403068/commits/548048e7f1155ee7975d281f2c6b9a005b9f9c6d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/refs/tags/v0.8.0...refs/tags/v0.8.1

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.8.1
---
 .../python-modules/tensordict/default.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index 29602609fbe4..218ae2bb3456 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -27,16 +27,24 @@
 
 buildPythonPackage rec {
   pname = "tensordict";
-  version = "0.8.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${version}";
-    hash = "sha256-2S0xpsJNDdIGoLbALAIcSEVqYD5Nq2YXs3mWFtSUvsA=";
+    hash = "sha256-ZYuu1vKhC5Yi9m3EsPUhA9OXHjmHafUJRCDnQIu5kFk=";
   };
 
+  # TODO: remove at next release
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version = "0.8.0"' \
+        'version = "0.8.1"'
+  '';
+
   build-system = [
     pybind11
     setuptools
