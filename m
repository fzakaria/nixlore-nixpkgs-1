From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.average: init at 2.3.4
Date: Fri, 13 Sep 2024 11:44:09 +0000
Message-ID: <341571.patch.adc9eb141c14@nixpkgs.nixlore.dev>
In-Reply-To: <341571@nixpkgs.nixlore.dev>
References: <341571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341571/commits/adc9eb141c144a06c3673563336fd9abc804e2b1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../custom-components/average/default.nix     | 25 +++++++++++++++++++
 .../custom-components/default.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/average/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/average/default.nix b/pkgs/servers/home-assistant/custom-components/average/default.nix
new file mode 100644
index 000000000000..be381233a116
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/average/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Limych";
+  domain = "average";
+  version = "2.3.4";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-average";
+    rev = version;
+    hash = "sha256-PfN2F1/ScVScXfh5jKQDZ6rK4XlqD9+YW8k4f4i3bk0=";
+  };
+
+  meta = with lib; {
+    description = "Average Sensor for Home Assistant";
+    homepage = "https://github.com/Limych/ha-average";
+    maintainers = with maintainers; [ matthiasbeyer ];
+    license = licenses.cc-by-nc-40;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index bd819ad0c36b..f1395d321052 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -10,6 +10,8 @@
 
   awtrix = callPackage ./awtrix {};
 
+  average = callPackage ./average {};
+
   better_thermostat = callPackage ./better_thermostat {};
 
   dwd = callPackage ./dwd { };
