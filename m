From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sync-io: init at 1.2.0
Date: Sun, 21 Jul 2024 06:35:12 +0000
Message-ID: <328840.patch.0e85fd98e3f7@nixpkgs.nixlore.dev>
In-Reply-To: <328840@nixpkgs.nixlore.dev>
References: <328840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328840/commits/0e85fd98e3f790b16dc3573c9f8dc0d826c9a919
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sync-io/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sy/sync-io/package.nix

diff --git a/pkgs/by-name/sy/sync-io/package.nix b/pkgs/by-name/sy/sync-io/package.nix
new file mode 100644
index 000000000000..f2b8dd7600be
--- /dev/null
+++ b/pkgs/by-name/sy/sync-io/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "sync-io";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "KhushalJangid";
+    repo = "sync.io";
+    rev = version;
+    hash = "sha256-MfUGAlZIMw41LoRz7H+UZbZcv5YtlsmQjba/P/L99LA=";
+  };
+
+  vendorHash = "sha256-X4wIeVLp1yHsWsQqaIsQZe9jRgRvSIeYSVDFPcafpTs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "HTTP based file sharing server to aid platform independent wireless file sharing between multiple devices";
+    homepage = "https://github.com/KhushalJangid/sync.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "Sync.io";
+  };
+}
