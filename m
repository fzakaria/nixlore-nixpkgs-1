From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uvloop: use system libuv
Date: Mon, 28 Oct 2024 11:59:01 +0000
Message-ID: <351870.patch.fc608df1bb9f@nixpkgs.nixlore.dev>
In-Reply-To: <351870@nixpkgs.nixlore.dev>
References: <351870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351870/commits/fc608df1bb9faf931223f4b0267ded35a5212468
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvloop/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 8ef7730047d5..5b0bf42e70df 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage rec {
 
   env.LIBUV_CONFIGURE_HOST = stdenv.hostPlatform.config;
 
+  pypaBuildFlags = [
+    "-C--global-option=build_ext"
+    "-C--global-option=--use-system-libuv"
+  ];
+
   buildInputs =
     [ libuv ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
