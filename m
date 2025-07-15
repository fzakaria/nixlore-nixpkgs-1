From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldav: 1.6.0 -> 2.0.1
Date: Tue, 15 Jul 2025 00:03:33 +0000
Message-ID: <419455.c3071378649@nixpkgs.nixlore.dev>
In-Reply-To: <419455@nixpkgs.nixlore.dev>
References: <419455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419455#issuecomment-3071378649
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this would be the required change for Home Assistant:
```diff
diff --git a/homeassistant/components/caldav/manifest.json b/homeassistant/components/caldav/manifest.json
index d0e0bd0b1d0..def0676f295 100644
--- a/homeassistant/components/caldav/manifest.json
+++ b/homeassistant/components/caldav/manifest.json
@@ -6,5 +6,5 @@
   "documentation": "https://www.home-assistant.io/integrations/caldav",
   "iot_class": "cloud_polling",
   "loggers": ["caldav", "vobject"],
-  "requirements": ["caldav==1.6.0", "icalendar==6.1.0"]
+  "requirements": ["caldav==2.0.1", "icalendar==6.1.0", "vobject==0.9.9"]
 }
diff --git a/requirements_all.txt b/requirements_all.txt
index 53bc939f588..c1c0f4e4c75 100644
--- a/requirements_all.txt
+++ b/requirements_all.txt
@@ -704,7 +704,7 @@ buienradar==1.0.6
 cached-ipaddress==0.10.0
 
 # homeassistant.components.caldav
-caldav==1.6.0
+caldav==2.0.1
 
 # homeassistant.components.cisco_mobility_express
 ciscomobilityexpress==0.3.9
@@ -3049,6 +3049,9 @@ venstarcolortouch==0.21
 # homeassistant.components.vilfo
 vilfo-api-client==0.5.0
 
+# homeassistant.components.caldav
+vobject==0.9.9
+
 # homeassistant.components.voip
 voip-utils==0.3.3
 
diff --git a/requirements_test_all.txt b/requirements_test_all.txt
index a18908ffe97..4fab7f17c62 100644
--- a/requirements_test_all.txt
+++ b/requirements_test_all.txt
@@ -622,7 +622,7 @@ buienradar==1.0.6
 cached-ipaddress==0.10.0
 
 # homeassistant.components.caldav
-caldav==1.6.0
+caldav==2.0.1
 
 # homeassistant.components.coinbase
 coinbase-advanced-py==1.2.2
@@ -2517,6 +2517,9 @@ venstarcolortouch==0.21
 # homeassistant.components.vilfo
 vilfo-api-client==0.5.0
 
+# homeassistant.components.caldav
+vobject==0.9.9
+
 # homeassistant.components.voip
 voip-utils==0.3.3
 
```
cc @soundstorm
