From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.calendar_export: init at 0.1.0
Date: Wed, 01 Jan 2025 20:52:20 +0000
Message-ID: <370039.patch.7faac508af7d@nixpkgs.nixlore.dev>
In-Reply-To: <370039@nixpkgs.nixlore.dev>
References: <370039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370039/commits/7faac508af7d39701a856bf8013e33f5674a600d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../calendar_export/package.nix               | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/calendar_export/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
new file mode 100644
index 000000000000..b63dee9ad998
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  icalendar,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "JosephAbbey";
+  domain = "calendar_export";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "JosephAbbey";
+    repo = "ha_calendar_export";
+    tag = "v${version}";
+    hash = "sha256-ULnkjnBc0oR1CwA+Mz1RnVamEXOKpgd60xryZMkCQwg=";
+  };
+
+  dependencies = [ icalendar ];
+
+  ignoreVersionRequirement = [ "icalendar" ];
+
+  meta = {
+    description = "Export calendar events in the iCalendar format";
+    homepage = "https://github.com/JosephAbbey/ha_calendar_export";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
