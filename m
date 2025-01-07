From: "Neal Fennimore" <hi@neal.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.frigate-hass-card: init at 6.3.4
Date: Tue, 07 Jan 2025 17:28:00 +0000
Message-ID: <371860.patch.1c59dca4a0e0@nixpkgs.nixlore.dev>
In-Reply-To: <371860@nixpkgs.nixlore.dev>
References: <371860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371860/commits/1c59dca4a0e0c320fc9bd788c59206aeb6a8688c
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../frigate-hass-card/package.nix             | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix
new file mode 100644
index 000000000000..fc09fb289fee
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+stdenv.mkDerivation rec {
+  pname = "frigate-hass-card";
+  version = "6.3.4";
+
+  # TODO: Migrate to fetchFromGitHub when yarn berry lock format is supported
+  src = fetchzip {
+    url = "https://github.com/dermotduffy/frigate-hass-card/releases/download/v${version}/frigate-hass-card.zip";
+    hash = "sha256-s15+FNfXFYeT7/5x/MMKeRIYhzY/j5qxgsye9FNkXcY=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp * $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A Lovelace card for Frigate in Home Assistant";
+    homepage = "https://github.com/dermotduffy/frigate-hass-card";
+    changelog = "https://github.com/dermotduffy/frigate-hass-card/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nealfennimore ];
+  };
+}
