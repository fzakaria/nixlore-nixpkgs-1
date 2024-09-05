From: "jokatzke" <jokatzke@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastapi-cli: fix name clash with fastapi
Date: Thu, 05 Sep 2024 07:35:34 +0000
Message-ID: <339728.patch.d6bc1b4f34fd@nixpkgs.nixlore.dev>
In-Reply-To: <339728@nixpkgs.nixlore.dev>
References: <339728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339728/commits/d6bc1b4f34fd8760016ccc259ddcbfddb123003e
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi-cli/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi-cli/default.nix b/pkgs/development/python-modules/fastapi-cli/default.nix
index b802b058df49..bfbfa0509a21 100644
--- a/pkgs/development/python-modules/fastapi-cli/default.nix
+++ b/pkgs/development/python-modules/fastapi-cli/default.nix
@@ -55,6 +55,10 @@ let self = buildPythonPackage rec {
     mainProgram = "fastapi";
     license = licenses.mit;
     maintainers = [ ];
+    # This package provides a `fastapi`-executable that is in conflict with the one from
+    # python3Packages.fastapi. Because this package is primarily used for the purpose of
+    # implementing the CLI for python3Packages.fastapi, we reduce the executable's priority
+    priority = 10;
   };
 };
 in self
