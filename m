From: "chn" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: format version string, change comment
Date: Sat, 19 Oct 2024 02:40:51 +0000
Message-ID: <349682.patch.b8f84d500559@nixpkgs.nixlore.dev>
In-Reply-To: <349682@nixpkgs.nixlore.dev>
References: <349682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349682/commits/b8f84d500559b8c247b258f9c0deafd2e9df9399
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lenovo-legion/app.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index 22aaaab92b8f..8733959be9a9 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -8,7 +8,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.18";
+  version = "0.0.18-unstable-2024-09-22";
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
@@ -30,15 +30,15 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   postPatch = ''
-    # only fixup application (legion-linux-gui), service (legiond) currently not installed so do not fixup
+    # fixup some hardcoded strings (version, FHS paths)
+    # only application (legion-linux-gui) was installed, service (legiond) not installed,
+    # so we only need to fixup files related to the application
     # version
     substituteInPlace ./setup.cfg \
-      --replace-fail "_VERSION" "${version}"
-
+      --replace-fail "_VERSION" "${builtins.head (lib.splitString "-" version)}"
     # /etc
     substituteInPlace ./legion_linux/legion.py \
       --replace-fail "/etc/legion_linux" "$out/share/legion_linux"
-
     # /usr
     substituteInPlace ./legion_linux/legion_gui.desktop \
       --replace-fail "Icon=/usr/share/pixmaps/legion_logo.png" "Icon=legion_logo"
