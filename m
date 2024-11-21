From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] color-scheme-generator: init at v0.9.2
Date: Thu, 21 Nov 2024 00:34:29 +0000
Message-ID: <357725.patch.4e54b1969044@nixpkgs.nixlore.dev>
In-Reply-To: <357725@nixpkgs.nixlore.dev>
References: <357725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357725/commits/4e54b1969044e350194c9c33500491c3b1b04eba
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nikolaizombie1/color_scheme_generator/releases/tag/v0.9.2
---
 .../co/color-scheme-generator/package.nix     | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/co/color-scheme-generator/package.nix

diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
new file mode 100644
index 000000000000..a2af281b70eb
--- /dev/null
+++ b/pkgs/by-name/co/color-scheme-generator/package.nix
@@ -0,0 +1,42 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  perl
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "color-scheme-generator";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "nikolaizombie1";
+    repo = "color_scheme_generator";
+    rev = "v${version}";
+    hash = "sha256-dumIf5W09BVJ0vjqxRETAvWPQ9cxHtD0v/jhV/Kd3cA=";
+  };
+
+  cargoHash = "sha256-L/JGIrLqi7FQYWPUGdMl45GwAIKZq4K8yKK8TXdF4TQ=";
+
+  nativeBuildInputs = [ perl ];
+
+  meta = with lib; {
+    description = "Quickly generate color schemes for waybar from an image.";
+    longDescription = ''
+    color_scheme_generator is a command line utility used to analyze images and generate color themes from them given a path to an image.
+
+    This command line utility behaves like a standard UNIX utility where the path to the image can be either piped in or sent a command line argument.
+
+    The intended purpose of this application is to automatically create color themes for Waybar, but it can be used for the bar in AwesomeWM or other applications to theme based on the on an image. This utility has a cache for the image analysis. This means that once an image has been analyzed once, the result will be saved in the cache and when an image is analyzed again, the results will be returned instantly
+
+    '';
+    homespage = "https://github.com/nikolaizombie1/color_scheme_generator";
+    license = licenses.gpl3;
+    maintainers = [ {
+      name = "Fabio J. Matos Nieves";
+      email = "fabio.matos999@gmail.com";
+      githubId = "70602908";
+      github = "nikolaizombie1";
+    } ];
+  };
+}
