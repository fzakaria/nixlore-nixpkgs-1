From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] myfitnesspal: unbreak with pythonRelaxDeps
Date: Sun, 27 Apr 2025 01:36:48 +0000
Message-ID: <402181.patch.54c9fb735ed4@nixpkgs.nixlore.dev>
In-Reply-To: <402181@nixpkgs.nixlore.dev>
References: <402181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402181/commits/54c9fb735ed45fcb5aa80962ab915fa241eeedef
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myfitnesspal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
index eec0de5766d5..79ff95e4a560 100644
--- a/pkgs/development/python-modules/myfitnesspal/default.nix
+++ b/pkgs/development/python-modules/myfitnesspal/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     hash = "sha256-eE807M8qFDlSMAcE+GFJyve1YfmlWmB3ML9VJhMUeIE=";
   };
 
+  pythonRelaxDeps = [ "typing-extensions" ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
