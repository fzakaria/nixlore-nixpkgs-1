From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mcsmanager-zip-tools: init at 1.0
Date: Tue, 01 Jul 2025 19:33:13 +0000
Message-ID: <421595.patch.58d8a1dc285d@nixpkgs.nixlore.dev>
In-Reply-To: <421595@nixpkgs.nixlore.dev>
References: <421595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421595/commits/58d8a1dc285dbaa8cbc51a7d495bdd502226fe07
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mc/mcsmanager-zip-tools/package.nix       | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcsmanager-zip-tools/package.nix

diff --git a/pkgs/by-name/mc/mcsmanager-zip-tools/package.nix b/pkgs/by-name/mc/mcsmanager-zip-tools/package.nix
new file mode 100644
index 000000000000..0765e2a727e2
--- /dev/null
+++ b/pkgs/by-name/mc/mcsmanager-zip-tools/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mcsmanager-zip-tools";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "MCSManager";
+    repo = "Zip-Tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6WiflLqAlERcCXXx0laxmsRdFGwiWKPU8Rk7E2szAPU=";
+  };
+
+  vendorHash = "sha256-otiqMUwNoZ7jTPNpAT2go8vJ5RDRPZ4At9yZYSgL74k=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight compression and decompression tool";
+    homepage = "https://github.com/MCSManager/Zip-Tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "file-zip";
+  };
+})
