From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.deutschebahn: init at 3.0.3
Date: Thu, 29 Aug 2024 14:20:34 +0000
Message-ID: <338192.patch.495ef00a952c@nixpkgs.nixlore.dev>
In-Reply-To: <338192@nixpkgs.nixlore.dev>
References: <338192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338192/commits/495ef00a952c3d48c3b24aa06f3bcc9e16f6b56f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../custom-components/default.nix             |  2 ++
 .../deutschebahn/default.nix                  | 30 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/deutschebahn/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index 409c39f5154b..3b35c3ffe3e4 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -12,6 +12,8 @@
 
   better_thermostat = callPackage ./better_thermostat {};
 
+  deutschebahn = callPackage ./deutschebahn {};
+
   dwd = callPackage ./dwd { };
 
   elevenlabs_tts = callPackage ./elevenlabs_tts {};
diff --git a/pkgs/servers/home-assistant/custom-components/deutschebahn/default.nix b/pkgs/servers/home-assistant/custom-components/deutschebahn/default.nix
new file mode 100644
index 000000000000..7ff34cc91162
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/deutschebahn/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  schiene,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "FaserF";
+  domain = "deutschebahn";
+  version = "3.0.3";
+
+  src = fetchFromGitHub {
+    owner = "FaserF";
+    repo = "ha-deutschebahn";
+    rev = "refs/tags/${version}";
+    hash = "sha256-NGgtPqhTAcYYimDquEv2N0dY+L0KxRKR4yuB8zFbmdo=";
+  };
+
+  propagatedBuildInputs = [
+    schiene
+  ];
+
+  meta = with lib; {
+    description = "Unofficial HA DB Integration, due to removal as of Home Assistant 2022.11";
+    homepage = "https://github.com/FaserF/deutschebahn";
+    maintainers = with maintainers; [ matthiasbeyer ];
+    license = licenses.asl20;
+  };
+}
