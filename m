From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add: servers/opnsense/opnborg - selfhosted opnsense appliance manager portal
Date: Sat, 19 Oct 2024 07:43:24 +0000
Message-ID: <349720.patch.f07f650e3e17@nixpkgs.nixlore.dev>
In-Reply-To: <349720@nixpkgs.nixlore.dev>
References: <349720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349720/commits/f07f650e3e1741c7b29cc2a0f458dd0d1eeab6fb
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/opnsense/opnborg/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/servers/opnsense/opnborg/default.nix

diff --git a/pkgs/servers/opnsense/opnborg/default.nix b/pkgs/servers/opnsense/opnborg/default.nix
new file mode 100644
index 000000000000..51b5a6b47866
--- /dev/null
+++ b/pkgs/servers/opnsense/opnborg/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "opnborg";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "paepckehh";
+    repo = "opnborg";
+    rev = "v${version}";
+    hash = "sha256-R8yl7dI+VNeY1OVoBo+CN88+2eSePjlzet/Zowj0cQs=";
+  };
+
+  vendorHash = "sha256-REXJryUcu+/AdVx1aK0nJ98Wq/EdhrZqL24kC1wK6mc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/paepckehh/opnborg/releases/tag/v${version}";
+    homepage = "https://paepcke.de/opnborg";
+    description = "Sefhosted OPNSense Appliance Backup & Configuration Management Portal";
+    license = licenses.bsd3;
+    mainProgram = "opnborg";
+    maintainers = with maintainers; [paepcke];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a723fbddfc4a..813175cfc8a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24655,6 +24655,8 @@ with pkgs;
     boost = boost179;
   };
 
+  opnborg = callPackage ../servers/opnsense/opnborg {};
+
   oven-media-engine = callPackage ../servers/misc/oven-media-engine { };
 
   p910nd = callPackage ../servers/p910nd { };
