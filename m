From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.localstack: fix build and refactor
Date: Sun, 10 Nov 2024 10:29:59 +0000
Message-ID: <354962.patch.494908f0fe86@nixpkgs.nixlore.dev>
In-Reply-To: <354962@nixpkgs.nixlore.dev>
References: <354962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354962/commits/494908f0fe86d07a31a77ae48a49ee8be876606f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/localstack/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/localstack/default.nix b/pkgs/development/python-modules/localstack/default.nix
index a48d8abefa86..08f03e1856f8 100644
--- a/pkgs/development/python-modules/localstack/default.nix
+++ b/pkgs/development/python-modules/localstack/default.nix
@@ -19,6 +19,7 @@
   rich,
   semver,
   setuptools,
+  setuptools-scm,
   tailer,
 }:
 
@@ -34,7 +35,10 @@ buildPythonPackage rec {
     hash = "sha256-8xdP/qpmfqmXDt1gNhzkAGlBR6dJYznKr9+/Un6N7mA=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     apispec
