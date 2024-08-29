From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant-custom-lovelace-modules.ha-floorplan: init at 1.0.44
Date: Thu, 29 Aug 2024 18:33:56 +0000
Message-ID: <338244.patch.4b4d72be8ad3@nixpkgs.nixlore.dev>
In-Reply-To: <338244@nixpkgs.nixlore.dev>
References: <338244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338244/commits/4b4d72be8ad3268cb39a1bb67db2836fd19201dd
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../ha-floorplan/default.nix                  | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
new file mode 100644
index 000000000000..b15791007177
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "ha-floorplan";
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
