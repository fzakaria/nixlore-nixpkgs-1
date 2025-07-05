From: "jason" <jason@whydoesnothing.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cloud-ddns: init at 0.5
Date: Sat, 05 Jul 2025 18:08:20 +0000
Message-ID: <422757.patch.d778918ada18@nixpkgs.nixlore.dev>
In-Reply-To: <422757@nixpkgs.nixlore.dev>
References: <422757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422757/commits/d778918ada186d9335e799ab4aec2f038b51df5a
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloud-ddns: init at 0.5

cloud-ddns: init at 0.5

nixos/cloud-ddns: add service module

cloud-ddns: init at 0.5
---
 pkgs/by-name/cl/cloud-ddns/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloud-ddns/package.nix

diff --git a/pkgs/by-name/cl/cloud-ddns/package.nix b/pkgs/by-name/cl/cloud-ddns/package.nix
new file mode 100644
index 000000000000..80f27765ce89
--- /dev/null
+++ b/pkgs/by-name/cl/cloud-ddns/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cloud-ddns";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "jason-m";
+    repo = "cloud-ddns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4JGSWaEHeFRHBkGBOEefsdiLgql4zff1lZvzMsc8xg0=";
+  };
+
+  vendorHash = "sha256-gD766ZPFJ9km3udSAB8TtmDk/J8OMd0863bvHqalMFo=";
+
+  meta = {
+    description = "Dynamic DNS bridge converting DynDNS requests to cloud DNS API calls";
+    longDescription = ''
+      This is a Go application that acts as a Dynamic DNS (DDNS) bridge,
+      converting DynDNS-formatted HTTP requests into API calls for cloud DNS services.
+      Supports AWS Route53, Cloudflare, Azure DNS, and DigitalOcean.
+    '';
+    homepage = "https://github.com/jason-m/cloud-ddns";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ jason-m ];
+    platforms = lib.platforms.unix;
+    mainProgram = "cloud-ddns";
+  };
+})
