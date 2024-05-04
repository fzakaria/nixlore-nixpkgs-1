From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python.sphinxHook: add tomli for python < 3.11
Date: Sat, 04 May 2024 21:49:59 +0000
Message-ID: <309124.patch.39c6aeb72e1f@nixpkgs.nixlore.dev>
In-Reply-To: <309124@nixpkgs.nixlore.dev>
References: <309124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309124/commits/39c6aeb72e1f71bcf2df36281562e9858fdbb6eb
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index c61cd77fc7ec..e306c3c0485c 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -251,7 +251,8 @@ in {
   sphinxHook = callPackage ({ makePythonHook, installShellFiles }:
     makePythonHook {
       name = "python${python.pythonVersion}-sphinx-hook";
-      propagatedBuildInputs = [ pythonOnBuildForHost.pkgs.sphinx installShellFiles ];
+      propagatedBuildInputs = [ pythonOnBuildForHost.pkgs.sphinx installShellFiles ]
+        ++ lib.optionals (python.pythonOlder "3.11") [ pythonOnBuildForHost.pkgs.tomli ];
       substitutions = {
         sphinxBuild = "${pythonOnBuildForHost.pkgs.sphinx}/bin/sphinx-build";
       };
