From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.localstack: add missing build-system
Date: Tue, 06 Aug 2024 14:06:19 +0000
Message-ID: <332735.patch.bc95f55eba7b@nixpkgs.nixlore.dev>
In-Reply-To: <332735@nixpkgs.nixlore.dev>
References: <332735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332735/commits/bc95f55eba7b59c67c25cb25c63f37bd19ca0766
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/localstack/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/localstack/default.nix b/pkgs/development/python-modules/localstack/default.nix
index e453d7e1c098..637e411ea65e 100644
--- a/pkgs/development/python-modules/localstack/default.nix
+++ b/pkgs/development/python-modules/localstack/default.nix
@@ -18,6 +18,7 @@
   requests,
   rich,
   semver,
+  setuptools,
   tailer,
 }:
 
@@ -33,6 +34,8 @@ buildPythonPackage rec {
     hash = "sha256-MAECVYO6+1JqSZN8PFvHcMWizeYBUnU+7o7l48uwpv4=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     apispec
     boto3
