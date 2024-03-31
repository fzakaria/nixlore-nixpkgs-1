From: "dylan madisetti" <dylan@madisetti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.custom-components.garmin_connect: init at unstable-2024-04-06
Date: Sun, 31 Mar 2024 16:29:55 +0000
Message-ID: <300507.patch.e8920b7fa665@nixpkgs.nixlore.dev>
In-Reply-To: <300507@nixpkgs.nixlore.dev>
References: <300507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300507/commits/e8920b7fa665ee6e048c4a37f1f9f85514abd5b4
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/default.nix             |  2 ++
 .../garmin_connect/default.nix                | 33 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index ad63a4bdc0b6..77ee65d59f39 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -14,6 +14,8 @@
 
   frigate = callPackage ./frigate {};
 
+  garmin_connect = callPackage ./garmin_connect {};
+
   govee-lan = callPackage ./govee-lan {};
 
   gpio = callPackage ./gpio {};
diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
new file mode 100644
index 000000000000..ef38b4ef12b7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, buildHomeAssistantComponent
+
+, garminconnect
+, tzlocal
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "cyberjunky";
+  domain = "garmin_connect";
+  version = "unstable-2024-04-06";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "home-assistant-garmin_connect";
+    rev = "d42edcabc67ba6a7f960e849c8aaec1aabef87c0";
+    sha256 = "sha256-KqbP6TpH9B0/AjtsW5TcWSNgUhND+w8rO6X8fHqtsDI=";
+  };
+
+  propagatedBuildInputs = [
+    garminconnect
+    tzlocal
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cyberjunky/home-assistant-garmin_connect";
+    license = licenses.mit;
+    description = "Garmin Connect integration for Home Assistant";
+    maintainers = with maintainers; [ dmadisetti ];
+  };
+}
