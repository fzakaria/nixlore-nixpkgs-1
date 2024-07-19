From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.midea_ac: init at 2024.9.2
Date: Fri, 19 Jul 2024 12:06:56 +0000
Message-ID: <328419.patch.15d726e10d08@nixpkgs.nixlore.dev>
In-Reply-To: <328419@nixpkgs.nixlore.dev>
References: <328419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328419/commits/15d726e10d082d9469cd78031cd140109c5d6ff6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant custom integration to control Midea (and associated
brands) air conditioners via LAN.

Co-authored-by: emilylange <git@emilylange.de>
---
 .../custom-components/default.nix             |  2 ++
 .../custom-components/midea_ac/default.nix    | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/midea_ac/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index 3687e3ac7cf0..d093f4f6d07d 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -34,6 +34,8 @@
 
   mass = callPackage ./mass { };
 
+  midea_ac = callPackage ./midea_ac { };
+
   midea_ac_lan = callPackage ./midea_ac_lan {};
 
   midea-air-appliances-lan = callPackage ./midea-air-appliances-lan {};
diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac/default.nix b/pkgs/servers/home-assistant/custom-components/midea_ac/default.nix
new file mode 100644
index 000000000000..f188355099f9
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  msmart-ng,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mill1000";
+  domain = "midea_ac";
+  version = "2024.9.2";
+
+  src = fetchFromGitHub {
+    owner = "mill1000";
+    repo = "midea-ac-py";
+    rev = version;
+    hash = "sha256-PVR3yuyWMilmyOS341pS73c9ocOrFfJ9dwiKEYqCtM4=";
+  };
+
+  dependencies = [ msmart-ng ];
+
+  meta = with lib; {
+    description = "Home Assistant custom integration to control Midea (and associated brands) air conditioners via LAN";
+    homepage = "https://github.com/mill1000/midea-ac-py";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      hexa
+      emilylange
+    ];
+  };
+}
