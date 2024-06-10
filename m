From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantalaimon: add wrapGAppsNoGuiHook to fix missing gobject typelibs
Date: Mon, 10 Jun 2024 20:35:20 +0000
Message-ID: <318904.patch.869a07b8ece9@nixpkgs.nixlore.dev>
In-Reply-To: <318904@nixpkgs.nixlore.dev>
References: <318904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318904/commits/869a07b8ece95f922a5f1adece9ad34f73b3eada
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/pantalaimon/default.nix      | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
index f12a51d75191..aa20babbea1b 100644
--- a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
@@ -4,6 +4,8 @@
 , fetchFromGitHub
 , installShellFiles
 , nixosTests
+, gobject-introspection
+, wrapGAppsNoGuiHook
 , enableDbusUi ? true
 }:
 
@@ -54,6 +56,17 @@ python3Packages.buildPythonApplication rec {
     pydbus
   ];
 
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+    gobject-introspection
+  ];
+
+  # Prevent double wrapping from wrapGApps and wrapPythonProgram
+  dontWrapGApps = true;
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+  ];
+
   nativeCheckInputs = with python3Packages; [
     aioresponses
     faker
