From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epy: add dependency removed from python stdlib
Date: Tue, 24 Jun 2025 21:25:44 +0000
Message-ID: <419693.patch.b99939dc9e91@nixpkgs.nixlore.dev>
In-Reply-To: <419693@nixpkgs.nixlore.dev>
References: <419693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419693/commits/b99939dc9e917c530d1a737139f414ced70d4926
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix epy build failure by adding dependency directly that was removed
from python standard library [1].

[1]: https://peps.python.org/pep-0594/#imghdr
---
 pkgs/by-name/ep/epy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
index 3b54ee697aca..efff04b3aec7 100644
--- a/pkgs/by-name/ep/epy/package.nix
+++ b/pkgs/by-name/ep/epy/package.nix
@@ -15,6 +15,8 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-gel503e8DXjrMJK9lpAZ6GxQsrahKX+SjiyRwKbiJUY=";
   };
 
+  dependencies = [ python3Packages.standard-imghdr ];
+
   nativeBuildInputs = [ python3Packages.poetry-core ];
 
   pythonImportsCheck = [
