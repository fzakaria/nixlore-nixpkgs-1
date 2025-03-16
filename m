From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nftrace: init at 0.1.0
Date: Sun, 16 Mar 2025 17:33:40 +0000
Message-ID: <390439.patch.229edc7e599f@nixpkgs.nixlore.dev>
In-Reply-To: <390439@nixpkgs.nixlore.dev>
References: <390439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390439/commits/229edc7e599fc6bb194597f91dd567f907c80965
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nftrace/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/nf/nftrace/package.nix

diff --git a/pkgs/by-name/nf/nftrace/package.nix b/pkgs/by-name/nf/nftrace/package.nix
new file mode 100644
index 000000000000..e61d533c0e7f
--- /dev/null
+++ b/pkgs/by-name/nf/nftrace/package.nix
@@ -0,0 +1,39 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "nftrace";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "aojea";
+    repo = "nftrace";
+    tag = "v${version}";
+    hash = "sha256-MTLl3XLDIjcK5GymW7D3B8+/A6W+kQ4cz5bbrfo6fQc=";
+  };
+
+  vendorHash = "sha256-UrsvUMdLWGX2QRFLxBLvMW1B5vZdcWI/lpyKiNAtA2o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Commodity tool to use nftables trace functionality";
+    homepage = "https://github.com/aojea/nftrace";
+    changelog = "https://github.com/aojea/nftrace/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "nftrace";
+  };
+}
