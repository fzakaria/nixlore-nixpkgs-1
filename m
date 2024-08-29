From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! home-assistant-custom-lovelace-modules.ha-floorplan: init at 1.0.44
Date: Thu, 29 Aug 2024 18:33:58 +0000
Message-ID: <338244.patch.16dd51a21472@nixpkgs.nixlore.dev>
In-Reply-To: <338244@nixpkgs.nixlore.dev>
References: <338244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338244/commits/16dd51a214725b2d3dfbac96526371fa4f850769
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha-floorplan/default.nix                  | 41 -------------------
 .../ha-floorplan/package.nix                  | 41 +++++++++++++++++++
 2 files changed, 41 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
deleted file mode 100644
index ef4eeafc0316..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "floorplan";
-  version = "1.0.44";
-
-  src = fetchFromGitHub {
-    owner = "ExperienceLovelace";
-    repo = "ha-floorplan";
-    rev = "refs/tags/${version}";
-    hash = "sha256-ajEA47H9nFXVcuvhwkDsxc5YYQWMsUXqHQ3t6tuAaxc=";
-  };
-
-  npmDepsHash = "sha256-/6H3XMraD7/usZBwmQaCDpV2n1Eed+U+G0f2YnjyWgk=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -R dist/* $out/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Floorplan for Home Assistant";
-    longDescription = ''
-      Bring new life to Home Assistant. By mapping entities to a SVG-object,
-      you're able to control devices, show states, calling services - and much
-      more. Add custom styling on top, to visualize whatever you can think of.
-      Your imagination just became the new limit.
-    '';
-    homepage = "https://github.com/ExperienceLovelace/ha-floorplan";
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/package.nix
new file mode 100644
index 000000000000..ef4eeafc0316
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "floorplan";
+  version = "1.0.44";
+
+  src = fetchFromGitHub {
+    owner = "ExperienceLovelace";
+    repo = "ha-floorplan";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ajEA47H9nFXVcuvhwkDsxc5YYQWMsUXqHQ3t6tuAaxc=";
+  };
+
+  npmDepsHash = "sha256-/6H3XMraD7/usZBwmQaCDpV2n1Eed+U+G0f2YnjyWgk=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -R dist/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Floorplan for Home Assistant";
+    longDescription = ''
+      Bring new life to Home Assistant. By mapping entities to a SVG-object,
+      you're able to control devices, show states, calling services - and much
+      more. Add custom styling on top, to visualize whatever you can think of.
+      Your imagination just became the new limit.
+    '';
+    homepage = "https://github.com/ExperienceLovelace/ha-floorplan";
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    license = lib.licenses.asl20;
+  };
+}
