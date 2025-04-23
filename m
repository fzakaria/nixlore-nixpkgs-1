From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magika: fix build failure
Date: Wed, 23 Apr 2025 09:24:19 +0000
Message-ID: <401078.patch.c07a02e97a0f@nixpkgs.nixlore.dev>
In-Reply-To: <401078@nixpkgs.nixlore.dev>
References: <401078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401078/commits/c07a02e97a0f1cbba7ec04e9a0ce7ba5d383d947
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index 1c36250fcc08..42b4092d72b9 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -6,7 +6,7 @@
   magika,
   numpy,
   onnxruntime,
-  poetry-core,
+  hatchling,
   python-dotenv,
   pythonOlder,
   stdenv,
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     hash = "sha256-490ixzk2Ywsc150PQS1tmlPcmbpeNwmxrFP1a8mY5jU=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  nativeBuildInputs = [ hatchling ];
 
   propagatedBuildInputs = [
     click
