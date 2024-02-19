From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.django-webpush: fix build
Date: Mon, 19 Feb 2024 09:02:45 +0000
Message-ID: <289926.patch.aa10a5bb2a2f@nixpkgs.nixlore.dev>
In-Reply-To: <289926@nixpkgs.nixlore.dev>
References: <289926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289926/commits/aa10a5bb2a2fd8256ca9c7b52fcc57f35db16e12
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: natsukium <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/django-webpush/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
index 44d670dfeede..37cf2cf792e3 100644
--- a/pkgs/development/python-modules/django-webpush/default.nix
+++ b/pkgs/development/python-modules/django-webpush/default.nix
@@ -32,6 +32,10 @@ buildPythonPackage rec {
     pywebpush
   ];
 
+  pythonRelaxDeps = [
+    "pywebpush"
+  ];
+
   # nothing to test
   doCheck = false;
 
