From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.xiaomi_miot: 0.7.21 -> 0.7.23
Date: Tue, 19 Nov 2024 15:31:40 +0000
Message-ID: <357305.patch.004380f3b95c@nixpkgs.nixlore.dev>
In-Reply-To: <357305@nixpkgs.nixlore.dev>
References: <357305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357305/commits/004380f3b95c8ba736a2d900662e8ba885bb3567
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/al-one/hass-xiaomi-miot/compare/v0.7.21...v0.7.23

Changelog: https://github.com/al-one/hass-xiaomi-miot/releases/tag/v0.7.23

Fix with home-assistant v2024.11:

```
  File "/var/lib/hass/custom_components/xiaomi_miot/__init__.py", line 30, in <module>
    from homeassistant.config import DATA_CUSTOMIZE
ImportError: cannot import name 'DATA_CUSTOMIZE' from 'homeassistant.config' (/nix/store/m1bqz8krvqssm8zq8i456ds5287dfvd9-homeassistant-2024.11.1/lib/python3.12/site-packages/homeassistant/config.py)
```

(cherry picked from commit 03e9fb3803d749d291af8f64fd0c67977ef05446)
---
 .../custom-components/xiaomi_miot/package.nix        | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
index cd6ac2080df3..6934aa251e9f 100644
--- a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
@@ -2,9 +2,8 @@
   lib,
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  hap-python,
+  construct,
   micloud,
-  pyqrcode,
   python-miio,
   nix-update-script,
 }:
@@ -12,19 +11,18 @@
 buildHomeAssistantComponent rec {
   owner = "al-one";
   domain = "xiaomi_miot";
-  version = "0.7.21";
+  version = "0.7.23";
 
   src = fetchFromGitHub {
     owner = "al-one";
     repo = "hass-xiaomi-miot";
     rev = "v${version}";
-    hash = "sha256-5MYA5MejQAANyjVqhqZtaIEQEs1K/aOx+1n+L9TmNmY=";
+    hash = "sha256-PTjkKuK+DAOmKREr0AHjFXzy4ktguD4ZOHcWuLedLH0=";
   };
 
-  propagatedBuildInputs = [
-    hap-python
+  dependencies = [
+    construct
     micloud
-    pyqrcode
     python-miio
   ];
 
