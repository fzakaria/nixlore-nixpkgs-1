From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.js2py: mark insecure
Date: Thu, 17 Oct 2024 05:55:42 +0000
Message-ID: <349209.patch.9a125361b306@nixpkgs.nixlore.dev>
In-Reply-To: <349209@nixpkgs.nixlore.dev>
References: <349209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349209/commits/9a125361b3063e8202a6067b1ba17dea77ef41c1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Marven11/CVE-2024-28397-js2py-Sandbox-Escape
(cherry picked from commit ac6983c06360b104851da95679c85ee5467fefa0)
---
 pkgs/development/python-modules/js2py/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/js2py/default.nix b/pkgs/development/python-modules/js2py/default.nix
index fd28870e0e76..1ecceaf8329e 100644
--- a/pkgs/development/python-modules/js2py/default.nix
+++ b/pkgs/development/python-modules/js2py/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PiotrDabkowski/Js2Py";
     license = licenses.mit;
     maintainers = with maintainers; [ onny ];
+    knownVulnerabilities = [ "CVE-2024-28397" ];
   };
 }
