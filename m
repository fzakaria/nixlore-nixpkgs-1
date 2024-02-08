From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/netbird: update docs & release notes
Date: Thu, 08 Feb 2024 12:25:42 +0000
Message-ID: <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236/commits/5e9af4a3d09a6655386264aa1274acea1cfda758
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json                   | 6 ++++++
 nixos/doc/manual/release-notes/rl-2505.section.md | 3 +++
 nixos/modules/services/networking/netbird.md      | 4 ++--
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 443cc445ad69..a103e8bd5cff 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -836,6 +836,12 @@
   "module-services-netbird-multiple-connections": [
     "index.html#module-services-netbird-multiple-connections"
   ],
+  "module-services-netbird-firewall": [
+    "index.html#module-services-netbird-firewall"
+  ],
+  "module-services-netbird-customization": [
+    "index.html#module-services-netbird-customization"
+  ],
   "module-services-mosquitto": [
     "index.html#module-services-mosquitto"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index d510c0773b6f..9a882717be57 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -370,6 +370,9 @@
   as before, you can use plugins like `python3Packages.jax-cuda12-plugin`.
 
 
+- `services.netbird.tunnels` was renamed to [`services.netbird.clients`](#opt-services.netbird.clients),
+  hardened (using dedicated less-privileged users) and significantly extended.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Other Notable Changes {#sec-release-25.05-notable-changes}
diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
index 435c2b16cc15..876c27cb0d22 100644
--- a/nixos/modules/services/networking/netbird.md
+++ b/nixos/modules/services/networking/netbird.md
@@ -17,10 +17,10 @@ Which is equivalent to:
 
 ```nix
 {
-  services.netbird.clients.default = {
+  services.netbird.clients.wt0 = {
     port = 51820;
-    interface = "wt0";
     name = "netbird";
+    interface = "wt0";
     hardened = false;
   };
 }
