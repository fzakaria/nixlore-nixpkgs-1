From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python313Packages.bloodyad: unbreak with pythonRelaxDeps
Date: Sun, 27 Apr 2025 01:36:51 +0000
Message-ID: <402181.patch.9530d7b9be82@nixpkgs.nixlore.dev>
In-Reply-To: <402181@nixpkgs.nixlore.dev>
References: <402181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402181/commits/9530d7b9be82d327b1aca7e100aca07ac8b5fa82
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bloodyad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index 1d56dee30547..2c148cc8fd54 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage rec {
     hash = "sha256-XqCP2GfS8hxlFU4Mndeh+7Ll2kXJ3Dei+AGp/oy0PUg=";
   };
 
+  pythonRelaxDeps = [ "cryptography" ];
+
   build-system = [ hatchling ];
 
   dependencies = [
