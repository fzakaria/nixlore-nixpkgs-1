From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.ftfy: modernize attribute names
Date: Tue, 06 Aug 2024 18:50:13 +0000
Message-ID: <332794.patch.18614a25c0db@nixpkgs.nixlore.dev>
In-Reply-To: <332794@nixpkgs.nixlore.dev>
References: <332794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332794/commits/18614a25c0db423ce61ebe38c32c2ba5640a2996
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ftfy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
index 952361dc33fc..d51041828a64 100644
--- a/pkgs/development/python-modules/ftfy/default.nix
+++ b/pkgs/development/python-modules/ftfy/default.nix
@@ -27,9 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-ebUFmI8p1XelipBpr+dVU6AqRuQt5gkcBmDNxngSutw=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ wcwidth ];
+  dependencies = [ wcwidth ];
+
+  pythonImportsCheck = [ "ftfy" ];
 
   nativeCheckInputs = [
     versionCheckHook
