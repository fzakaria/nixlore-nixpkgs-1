From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaconv: disable tests for python 3.12
Date: Tue, 09 Jul 2024 19:35:38 +0000
Message-ID: <325919.patch.b547fadbd5a2@nixpkgs.nixlore.dev>
In-Reply-To: <325919@nixpkgs.nixlore.dev>
References: <325919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325919/commits/b547fadbd5a276a8b562842cc9fed94ddb7107c6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79a5e9bfc58334fa558e94d8010d356bb0af7113)
---
 pkgs/development/python-modules/jaconv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jaconv/default.nix b/pkgs/development/python-modules/jaconv/default.nix
index 474b168c6042..e1813ef320ab 100644
--- a/pkgs/development/python-modules/jaconv/default.nix
+++ b/pkgs/development/python-modules/jaconv/default.nix
@@ -21,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-9ruhOLaYNESeKOwJs3IN6ct66fSq7My9DOyA7/cH3d0=";
   };
 
+  doCheck = pythonOlder "3.12";
+
   nativeCheckInputs = [
     nose
     pytestCheckHook
