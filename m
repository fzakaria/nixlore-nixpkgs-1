From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.finetuning-scheduler: unbreak by removing setuptools bounds
Date: Sun, 20 Apr 2025 04:29:03 +0000
Message-ID: <400253.patch.b4f359954b8f@nixpkgs.nixlore.dev>
In-Reply-To: <400253@nixpkgs.nixlore.dev>
References: <400253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400253/commits/b4f359954b8f501d3f2740715d9fe8b800932eaf
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/finetuning-scheduler/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 7ed20b6d9aa0..1e30ec86f36b 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -37,6 +37,10 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    sed -e 's/"setuptools[<>].*"/"setuptools"/' -i pyproject.toml
+  '';
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
