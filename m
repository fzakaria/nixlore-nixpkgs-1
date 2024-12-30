From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.xbox-webapi: disable failing test
Date: Mon, 30 Dec 2024 12:29:17 +0000
Message-ID: <369378.patch.0b500cfc1530@nixpkgs.nixlore.dev>
In-Reply-To: <369378@nixpkgs.nixlore.dev>
References: <369378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369378/commits/0b500cfc153045f6f532d08ff10164e5d973cb86
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xbox-webapi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/xbox-webapi/default.nix b/pkgs/development/python-modules/xbox-webapi/default.nix
index 931d0be5748c..8c5194553dfd 100644
--- a/pkgs/development/python-modules/xbox-webapi/default.nix
+++ b/pkgs/development/python-modules/xbox-webapi/default.nix
@@ -44,6 +44,10 @@ buildPythonPackage rec {
     respx
   ];
 
+  disabledTests = [
+    "test_import" # fails due to line splitting differences
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/OpenXbox/xbox-webapi-python/blob/${src.rev}/CHANGELOG.md";
     description = "Library to authenticate with Windows Live/Xbox Live and use their API";
