From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonvpn-cli: fix runtime crash
Date: Mon, 03 Jun 2024 18:13:36 +0000
Message-ID: <316985.patch.78a4594569b9@nixpkgs.nixlore.dev>
In-Reply-To: <316985@nixpkgs.nixlore.dev>
References: <316985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316985/commits/78a4594569b9787179d3a84b2387c73d3e1c02cf
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/protonvpn-cli/default.nix            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
index e480ab5f67b1..b3894adedec0 100644
--- a/pkgs/applications/networking/protonvpn-cli/default.nix
+++ b/pkgs/applications/networking/protonvpn-cli/default.nix
@@ -5,6 +5,8 @@
 , protonvpn-nm-lib
 , pythondialog
 , dialog
+, wrapGAppsNoGuiHook
+, gobject-introspection
 }:
 
 buildPythonApplication rec {
@@ -21,6 +23,17 @@ buildPythonApplication rec {
     sha256 = "sha256-KhfogC23i7THe6YZJ6Sy1+q83vZupHsS69NurHCeo8I=";
   };
 
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+    gobject-introspection
+  ];
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+  ];
+
   propagatedBuildInputs = [
     protonvpn-nm-lib
     pythondialog
