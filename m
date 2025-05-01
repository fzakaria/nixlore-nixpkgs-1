From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/amule: add manual
Date: Thu, 01 May 2025 13:26:08 +0000
Message-ID: <403310.patch.2fcb301742fe@nixpkgs.nixlore.dev>
In-Reply-To: <403310@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310/commits/2fcb301742fec6e2445829b366511275b6b52287
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json             |  3 +++
 nixos/modules/services/networking/amuled.md | 30 +++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/modules/services/networking/amuled.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 5c4a6e4bc28c..a761a2989c08 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -71,6 +71,9 @@
   "modular-services": [
     "index.html#modular-services"
   ],
+  "module-services-amule": [
+    "index.html#module-services-amule"
+  ],
   "module-services-anubis": [
     "index.html#module-services-anubis"
   ],
diff --git a/nixos/modules/services/networking/amuled.md b/nixos/modules/services/networking/amuled.md
new file mode 100644
index 000000000000..10124ad7bd22
--- /dev/null
+++ b/nixos/modules/services/networking/amuled.md
@@ -0,0 +1,30 @@
+# aMule {#module-services-amule}
+
+[aMule](https://www.amule.org/) is a free and open-source peer-to-peer file sharing client that supports the eD2k and Kad networks.
+It allows users to search for, download, and share files with others on these networks.
+The `amuled` daemon is the command-line version of aMule, designed to run as a background service without a graphical user interface, making it suitable for servers or headless systems.
+It handles finding sources, managing download and upload queues, and interacting with the eD2k servers and Kad network.
+
+Here an example which also enables the web server and sets custom paths for the downloads:
+
+```nix
+{
+  services.amule = {
+    enable = true;
+    openPeerPorts = true;
+    openWebServerPort = true;
+    ExternalConnectPasswordFile = "/run/secrets/amule-password";
+    WebServerPasswordFile = "/run/secrets/amule-web/password";
+    settings = {
+      eMule = {
+        IncomingDir = "/mnt/hd/amule";
+        TempDir = "/mnt/hd/amule/Temp";
+      };
+      WebServer.Enabled = 1;
+    };
+  };
+}
+```
+
+You can connect using `amulegui` and choosing the host, port (`4712` by default) and password, the username is always `amule`.
+Otherwise, if you enabled the web server, connect using the browser (port `4711` by default).
