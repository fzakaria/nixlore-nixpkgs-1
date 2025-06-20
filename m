From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: document defining basic systemd services
Date: Fri, 20 Jun 2025 09:46:06 +0000
Message-ID: <418385.patch.aba83e0a5de6@nixpkgs.nixlore.dev>
In-Reply-To: <418385@nixpkgs.nixlore.dev>
References: <418385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418385/commits/aba83e0a5de6af2614cac9713c54fe99b6f680f4
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../administration/service-mgmt.chapter.md    | 23 ++++++++++++++++++-
 nixos/doc/manual/redirects.json               |  3 +++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/administration/service-mgmt.chapter.md b/nixos/doc/manual/administration/service-mgmt.chapter.md
index 49e8d801fb80..8b64e4823c6e 100644
--- a/nixos/doc/manual/administration/service-mgmt.chapter.md
+++ b/nixos/doc/manual/administration/service-mgmt.chapter.md
@@ -121,7 +121,28 @@ Hence [garbage collection](#sec-nix-gc) will remove that file and you
 will wind up with a broken symlink in your systemd configuration, which
 in turn will not make the service / timer start on login.
 
-## Template units {#sect-nixos-systemd-template-units}
+### Defining custom services {#sect-nixos-systemd-custom-services}
+
+You can define services by adding them to `systemd.services`:
+
+```nix
+systemd.services.myservice = {
+  after = [ "network-online.target" ];
+  requires = [ "network-online.target" ];
+
+  before = [ "multi-user.target" ];
+  wantedBy = [ "multi-user.target" ];
+
+  serviceConfig = {
+    ExecStart = "...";
+  };
+};
+```
+
+If you want to specify a multi-line script for `ExecStart`,
+you may want to use `pkgs.writeShellScript`.
+
+### Template units {#sect-nixos-systemd-template-units}
 
 systemd supports templated units where a base unit can be started multiple
 times with a different parameter. The syntax to accomplish this is
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 625dd1516cd5..c845a318991f 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1532,6 +1532,9 @@
   "sect-nixos-systemd-nixos": [
     "index.html#sect-nixos-systemd-nixos"
   ],
+  "sect-nixos-systemd-custom-services": [
+    "index.html#sect-nixos-systemd-custom-services"
+  ],
   "sect-nixos-systemd-template-units": [
     "index.html#sect-nixos-systemd-template-units"
   ],
