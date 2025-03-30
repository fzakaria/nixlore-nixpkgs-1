From: "Ivan Kovalev" <ivan@ikovalev.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cloudflare-ddns: init at 1.15.1
Date: Sun, 30 Mar 2025 16:46:40 +0000
Message-ID: <394668.patch.f7548864712c@nixpkgs.nixlore.dev>
In-Reply-To: <394668@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668/commits/f7548864712cccad29d63af212c7563f274be5d7
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-ddns/package.nix | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudflare-ddns/package.nix

diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
new file mode 100644
index 000000000000..366936848246
--- /dev/null
+++ b/pkgs/by-name/cl/cloudflare-ddns/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "cloudflare-ddns";
+  version = "1.15.1";
+
+  src = fetchFromGitHub {
+    owner = "favonia";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-/806eUsuWhiCnvO1DasPW2xVFYYxnmki3KIDre7gjrg=";
+  };
+
+  vendorHash = "sha256-XIfPL1BNA8mcQH+w4AhThh80gh/1vUjKDtFN97O5zqw=";
+
+  subPackages = [
+    "cmd/ddns"
+  ];
+
+  meta = with lib; {
+    description = "Dynamic DNS (DDNS) client for Cloudflare";
+    longDescription = ''
+      A feature-rich and robust Cloudflare DDNS updater with a small footprint.
+      The program will detect your machine’s public IP addresses and update DNS records using the Cloudflare API.
+    '';
+    homepage = "https://github.com/favonia/cloudflare-ddns";
+    mainProgram = "ddns";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix ++ platforms.darwin;
+  };
+}
