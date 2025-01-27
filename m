From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python312Packages.motor: relax pymongo constraint
Date: Mon, 27 Jan 2025 09:03:23 +0000
Message-ID: <377253.patch.f19228bcd214@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/f19228bcd21467e597bb5b195b885d7f48d47137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/motor/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/motor/default.nix b/pkgs/development/python-modules/motor/default.nix
index 28467364760e..4733f3c7fa6b 100644
--- a/pkgs/development/python-modules/motor/default.nix
+++ b/pkgs/development/python-modules/motor/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage rec {
     hatch-requirements-txt
   ];
 
+  pythonRelaxDeps = [ "pymongo" ];
+
   dependencies = [ pymongo ];
 
   nativeCheckInputs = [ mockupdb ];
