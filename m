From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-modules.battery_notes: init at 2.8.3
Date: Sun, 09 Feb 2025 09:15:30 +0000
Message-ID: <380571.patch.25b84bec2a03@nixpkgs.nixlore.dev>
In-Reply-To: <380571@nixpkgs.nixlore.dev>
References: <380571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380571/commits/25b84bec2a038cc97dfced5845b9f038561a2907
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../battery_notes/package.nix                 | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/battery_notes/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
new file mode 100644
index 000000000000..e7b22a47b713
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  colorlog,
+  ruff,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "andrew-codechimp";
+  domain = "battery_notes";
+  version = "2.8.3";
+
+  src = fetchFromGitHub {
+    owner = "andrew-codechimp";
+    repo = "HA-Battery-Notes";
+    tag = version;
+    hash = "sha256-6CgIZS/Qmz0EP3s5uOErlDhRBSnmEuPsGXpyJwXU3AM=";
+  };
+
+  dependencies = [
+    colorlog
+    ruff
+  ];
+
+  meta = {
+    changelog = "https://github.com/andrew-codechimp/HA-Battery-Notes/releases/tag/v${version}";
+    description = ''
+      A Home Assistant integration to provide battery notes of devices
+    '';
+    homepage = "https://github.com/andrew-codechimp/HA-Battery-Notes";
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    license = lib.licenses.mit;
+  };
+}
+
