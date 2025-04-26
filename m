From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beanhub-cli: unbreak by relaxing rich
Date: Sat, 26 Apr 2025 15:14:47 +0000
Message-ID: <402059.patch.f0f7306a4af2@nixpkgs.nixlore.dev>
In-Reply-To: <402059@nixpkgs.nixlore.dev>
References: <402059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402059/commits/f0f7306a4af23c2e1173fa2fa51f4595338acbd0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beanhub-cli/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
index 31d3fae9ede1..a5f907098e8e 100644
--- a/pkgs/development/python-modules/beanhub-cli/default.nix
+++ b/pkgs/development/python-modules/beanhub-cli/default.nix
@@ -51,6 +51,10 @@ buildPythonPackage rec {
     hash = "sha256-mGLg6Kgur2LAcujFzO/rkSPAC2t3wR5CO2AeOO0+bFI=";
   };
 
+  pythonRelaxDeps = [
+    "rich"
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
