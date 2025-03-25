From: "willow" <52585984+Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Tue, 25 Mar 2025 16:20:31 +0000
Message-ID: <393122.patch.30c407a961bd@nixpkgs.nixlore.dev>
In-Reply-To: <393122@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122/commits/30c407a961bd8044739dd825b56cf68758c73212
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools-scm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
index 9ce94f6c964f..8dcf2dcea3c8 100644
--- a/pkgs/development/python-modules/setuptools-scm/default.nix
+++ b/pkgs/development/python-modules/setuptools-scm/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-oYOWobwCGcl00adGErEfnc4NW9ix3FXGX2rH/WCejCg=";
   };
 
+  postPatch = if (pythonOlder "3.11") then ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'tomli<=2.0.2' 'tomli'
+  '' else null;
+
   build-system = [ setuptools ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   dependencies = [
