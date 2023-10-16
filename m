From: "ProminentRetail" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catfish: fix double wrapping resulting in wrong StartupWMClass
Date: Mon, 16 Oct 2023 06:09:14 +0000
Message-ID: <261331.patch.2d6d4c324dc6@nixpkgs.nixlore.dev>
In-Reply-To: <261331@nixpkgs.nixlore.dev>
References: <261331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261331/commits/2d6d4c324dc631405658ff2be120e0a45cc6e518
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/catfish/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/xfce/applications/catfish/default.nix b/pkgs/desktops/xfce/applications/catfish/default.nix
index dd6def83ff4e..ad0666f4c723 100644
--- a/pkgs/desktops/xfce/applications/catfish/default.nix
+++ b/pkgs/desktops/xfce/applications/catfish/default.nix
@@ -52,6 +52,12 @@ python3Packages.buildPythonApplication rec {
     xfconf
   ];
 
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   # Explicitly set the prefix dir in "setup.py" because setuptools is
   # not using "$out" as the prefix when installing catfish data. In
   # particular the variable "__catfish_data_directory__" in
