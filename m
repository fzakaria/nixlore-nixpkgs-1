From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.tuya-local: init at 2024.2.1
Date: Sun, 03 Mar 2024 12:51:39 +0000
Message-ID: <293004.patch.8ac8aae570f3@nixpkgs.nixlore.dev>
In-Reply-To: <293004@nixpkgs.nixlore.dev>
References: <293004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293004/commits/8ac8aae570f3a6c16be26aeef29bcbcf9c3ac377
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/default.nix             |  2 ++
 .../custom-components/tuya-local/default.nix  | 29 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/tuya-local/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index 8fc059586bd0..c82087d9634a 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -18,5 +18,7 @@
 
   prometheus_sensor = callPackage ./prometheus_sensor {};
 
+  tuya-local = callPackage ./tuya-local {};
+
   waste_collection_schedule = callPackage ./waste_collection_schedule {};
 }
diff --git a/pkgs/servers/home-assistant/custom-components/tuya-local/default.nix b/pkgs/servers/home-assistant/custom-components/tuya-local/default.nix
new file mode 100644
index 000000000000..6f57dfcbd38b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/tuya-local/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+, tinytuya
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "make-all";
+  domain = "tuya_local";
+  version = "2024.2.1";
+
+  src = fetchFromGitHub {
+    owner = "make-all";
+    repo = "tuya-local";
+    rev = version;
+    hash = "sha256-mFqx5TlKfyUV1l+2sG3+NxznSwT3MSeFJi+GM3Hgdzw=";
+  };
+
+  propagatedBuildInputs = [
+    tinytuya
+  ];
+
+  meta = with lib; {
+    description = "Local support for Tuya devices in Home Assistant";
+    homepage = "https://github.com/make-all/tuya-local/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ traxys ];
+  };
+}
