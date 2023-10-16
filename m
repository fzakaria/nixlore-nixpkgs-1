From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! catfish: fix double wrapping resulting in wrong StartupWMClass
Date: Mon, 16 Oct 2023 06:09:15 +0000
Message-ID: <261331.patch.fd9d66d47f34@nixpkgs.nixlore.dev>
In-Reply-To: <261331@nixpkgs.nixlore.dev>
References: <261331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261331/commits/fd9d66d47f348077a3260b859baa639bd8de11b6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md
---
 pkgs/desktops/xfce/applications/catfish/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/catfish/default.nix b/pkgs/desktops/xfce/applications/catfish/default.nix
index ad0666f4c723..0cec370e1acc 100644
--- a/pkgs/desktops/xfce/applications/catfish/default.nix
+++ b/pkgs/desktops/xfce/applications/catfish/default.nix
@@ -52,12 +52,6 @@ python3Packages.buildPythonApplication rec {
     xfconf
   ];
 
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
   # Explicitly set the prefix dir in "setup.py" because setuptools is
   # not using "$out" as the prefix when installing catfish data. In
   # particular the variable "__catfish_data_directory__" in
@@ -70,6 +64,12 @@ python3Packages.buildPythonApplication rec {
   # Disable check because there is no test in the source distribution
   doCheck = false;
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   passthru.updateScript = gitUpdater { rev-prefix = "${pname}-"; };
 
   meta = with lib; {
