From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mcsmanager-pty: init at 1.5.1
Date: Tue, 01 Jul 2025 19:33:12 +0000
Message-ID: <421595.patch.e2a12ab98c93@nixpkgs.nixlore.dev>
In-Reply-To: <421595@nixpkgs.nixlore.dev>
References: <421595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421595/commits/e2a12ab98c93b2dd97106d530fc52bc0def0f445
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcsmanager-pty/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcsmanager-pty/package.nix

diff --git a/pkgs/by-name/mc/mcsmanager-pty/package.nix b/pkgs/by-name/mc/mcsmanager-pty/package.nix
new file mode 100644
index 000000000000..78ebf61eed50
--- /dev/null
+++ b/pkgs/by-name/mc/mcsmanager-pty/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mcsmanager-pty";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "MCSManager";
+    repo = "PTY";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mmHnJ+sdLqFmXv5jIeokkYZFbOSPoZEqlYeBRSVVDN4=";
+  };
+
+  vendorHash = "sha256-WfTp8Nsz9N5PYWDJF3EI6pqC+T3vnAW/kdevY7Bw4Rg=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform pseudo-teletype application";
+    homepage = "https://github.com/MCSManager/PTY";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "pty";
+  };
+})
