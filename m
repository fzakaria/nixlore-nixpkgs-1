From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] waagent: fix re-execution
Date: Thu, 14 Dec 2023 13:13:09 +0000
Message-ID: <274220.patch.f12915c4e0c1@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220/commits/f12915c4e0c143774d3139d6accb7a66df252fb9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waagent re-executes itself in UpdateHandler.run_latest, even if
autoupdate is disabled.
It manually spawns a python interprever with argv0, so make sure we set
this to the right place.
PATH contains our PYTHON, and PYTHONPATH stays set, so this should
somewhat still work.
---
 .../networking/cluster/waagent/default.nix    | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
index e796f95f4df0..45fc40384763 100644
--- a/pkgs/applications/networking/cluster/waagent/default.nix
+++ b/pkgs/applications/networking/cluster/waagent/default.nix
@@ -38,16 +38,31 @@ python.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = [ python.pkgs.distro ];
 
-  # The binary entrypoint and udev rules are placed to the wrong place.
+  # The udev rules are placed to the wrong place.
   # Move them to their default location.
+  # Keep $out/${python.sitePackages}/usr/sbin/waagent where it is.
+  # waagent re-executes itself in UpdateHandler.run_latest, even if autoupdate
+  # is disabled, manually spawning a python interprever with argv0.
+  # We can't use the default python program wrapping mechanism, as it uses
+  # wrapProgram which doesn't support --argv0.
+  # So instead we make our own wrapper in $out/bin/waagent, setting PATH and
+  # PYTHONPATH.
+  # PATH contains our PYTHON, and PYTHONPATH stays set, so this should somewhat
+  # still work.
   preFixup = ''
-    mv $out/${python.sitePackages}/usr/sbin $out/bin
-    rm $out/bin/waagent2.0
-    rmdir $out/${python.sitePackages}/usr
-
     mv $out/${python.sitePackages}/etc $out/
+
+    buildPythonPath
+
+    mkdir -p $out/bin
+    makeWrapper $out/${python.sitePackages}/usr/sbin/waagent $out/bin/waagent \
+      --set PYTHONPATH $PYTHONPATH \
+      --prefix PATH : $program_PATH \
+      --argv0 $out/${python.sitePackages}/usr/sbin/waagent
   '';
 
+  dontWrapPythonPrograms = false;
+
   meta = {
     description = "The Microsoft Azure Linux Agent (waagent)";
     longDescription = ''
