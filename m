From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.apexcharts-card: init at 2.1.2
Date: Thu, 25 Jul 2024 18:20:25 +0000
Message-ID: <329967.patch.f88eb8899464@nixpkgs.nixlore.dev>
In-Reply-To: <329967@nixpkgs.nixlore.dev>
References: <329967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329967/commits/f88eb8899464609fb8abcd93bebff5947207d012
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

📈 A Lovelace card to display advanced graphs and charts based on
ApexChartsJS for Home Assistant
---
 .../apexcharts-card/default.nix               | 37 +++++++++++++++++++
 .../custom-lovelace-modules/default.nix       |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix
new file mode 100644
index 000000000000..739491acb180
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "apexcharts-card";
+  version = "2.1.2";
+
+  src = fetchFromGitHub {
+    owner = "RomRider";
+    repo = "apexcharts-card";
+    rev = "v${version}";
+    hash = "sha256-bB/FCNVBK8vOfT3q9+qNssNJCtiN7ReqrsJoobf5dpU=";
+  };
+
+  npmDepsHash = "sha256-vT5/9/cHkUidqxQdoJK4U7mzuk8w/ryEaqKPxy5MNcY=";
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
+  meta = with lib; {
+    description = "A Lovelace card to display advanced graphs and charts based on ApexChartsJS for Home Assistant";
+    homepage = "https://github.com/RomRider/apexcharts-card";
+    changelog = "https://github.com/RomRider/apexcharts-card/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
index d2b16943a59a..ad49333bbcc8 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
@@ -4,6 +4,8 @@
 {
   android-tv-card = callPackage ./android-tv-card { };
 
+  apexcharts-card = callPackage ./apexcharts-card { };
+
   button-card = callPackage ./button-card { };
 
   card-mod = callPackage ./card-mod { };
