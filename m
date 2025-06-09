From: "Michael Stapelberg" <michael@stapelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: fix pretix-manage runserver by using makeWrapper
Date: Mon, 09 Jun 2025 11:32:50 +0000
Message-ID: <415274.patch.b30dbb1bae73@nixpkgs.nixlore.dev>
In-Reply-To: <415274@nixpkgs.nixlore.dev>
References: <415274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415274/commits/b30dbb1bae7301b20fd6419d57433a1201bffda8
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that running pretix runserver does not work:

% nix run .#pretix -- runserver localhost:8001
  File "/nix/store/ack7nv8s8g5lcmypr9ayb5291n0yk4ad-pretix-2025.5.0/bin/pretix-manage", line 2
    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax

I don’t know exactly how or why I get a Python error when
bin/pretix-manage clearly has a Bash shebang, but I looked
at other django web apps in nixpkgs and noticed that they
were using a different way to create the manage.py wrapper.
And indeed, when using makeWrapper, runserver starts working.
---
 pkgs/by-name/pr/pretix/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 8743450e547d..8d054250b49b 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -222,7 +222,9 @@ python.pkgs.buildPythonApplication rec {
 
   postInstall = ''
     mkdir -p $out/bin
-    cp ./src/manage.py $out/bin/pretix-manage
+    cp ./src/manage.py $out/${python.sitePackages}/pretix/manage.py
+    makeWrapper $out/${python.sitePackages}/pretix/manage.py $out/bin/pretix-manage \
+      --prefix PYTHONPATH : "$PYTHONPATH"
 
     # Trim packages size
     rm -rfv $out/${python.sitePackages}/pretix/static.dist/node_prefix
