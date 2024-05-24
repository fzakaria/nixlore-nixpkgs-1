From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] adguard-exporter: Rename to prometheus-adguardhome-exporter
Date: Fri, 24 May 2024 13:44:39 +0000
Message-ID: <314291.patch.842849b4e6ae@nixpkgs.nixlore.dev>
In-Reply-To: <314291@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291/commits/842849b4e6ae032f30ed6ac334c04d4c81915eed
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ad/adguard-exporter/package.nix  | 22 -------------------
 .../package.nix                               | 22 +++++++++++++++++++
 2 files changed, 22 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/ad/adguard-exporter/package.nix
 create mode 100644 pkgs/by-name/ad/prometheus-adguardhome-exporter/package.nix

diff --git a/pkgs/by-name/ad/adguard-exporter/package.nix b/pkgs/by-name/ad/adguard-exporter/package.nix
deleted file mode 100644
index 75b64d916e42..000000000000
--- a/pkgs/by-name/ad/adguard-exporter/package.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule {
-  name = "adguard-exporter";
-  version = "0-unstable-2020-11-07";
-
-  src = fetchFromGitHub {
-    owner = "Griffen8280";
-    repo = "adguard-exporter";
-    rev = "5c18890cdce3dd3068904846df8a7d25aa0e4bf5";
-    sha256 = "sha256-mrZ8I2KCd32XXDZoN3SuuhkF5ePpsUGDMAkcPO4qPs8=";
-  };
-
-  vendorHash = "sha256-nm+B7Qjtx/NHqGuaqVKt2kM9ZvSNYHhTfLxHeu4hlT4=";
-
-  meta = with lib; {
-    description = "Adguard exporter based on eko/pihole-exporter";
-    homepage = "https://github.com/Griffen8280/adguard-exporter";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthiasbeyer ];
-  };
-}
diff --git a/pkgs/by-name/ad/prometheus-adguardhome-exporter/package.nix b/pkgs/by-name/ad/prometheus-adguardhome-exporter/package.nix
new file mode 100644
index 000000000000..75b64d916e42
--- /dev/null
+++ b/pkgs/by-name/ad/prometheus-adguardhome-exporter/package.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule {
+  name = "adguard-exporter";
+  version = "0-unstable-2020-11-07";
+
+  src = fetchFromGitHub {
+    owner = "Griffen8280";
+    repo = "adguard-exporter";
+    rev = "5c18890cdce3dd3068904846df8a7d25aa0e4bf5";
+    sha256 = "sha256-mrZ8I2KCd32XXDZoN3SuuhkF5ePpsUGDMAkcPO4qPs8=";
+  };
+
+  vendorHash = "sha256-nm+B7Qjtx/NHqGuaqVKt2kM9ZvSNYHhTfLxHeu4hlT4=";
+
+  meta = with lib; {
+    description = "Adguard exporter based on eko/pihole-exporter";
+    homepage = "https://github.com/Griffen8280/adguard-exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
