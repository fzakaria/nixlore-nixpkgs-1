From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pytest-datadir: enable doCheck
Date: Sat, 30 Mar 2024 22:50:23 +0000
Message-ID: <300338.patch.8745a387f058@nixpkgs.nixlore.dev>
In-Reply-To: <300338@nixpkgs.nixlore.dev>
References: <300338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300338/commits/8745a387f058b770c1e56e80a43d8643e53b60b6
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runtime deps check fails otherwise.
---
 pkgs/development/python-modules/pytest-datadir/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-datadir/default.nix b/pkgs/development/python-modules/pytest-datadir/default.nix
index 4adaee73ceae..32e3742644fa 100644
--- a/pkgs/development/python-modules/pytest-datadir/default.nix
+++ b/pkgs/development/python-modules/pytest-datadir/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  doCheck = true;
+
   pythonImportsCheck = [ "pytest_datadir" ];
 
   meta = with lib; {
