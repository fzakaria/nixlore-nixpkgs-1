From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chart-doc-gen: init at 0.5.0
Date: Thu, 05 Jun 2025 14:09:23 +0000
Message-ID: <414240.patch.ffa15070cd4f@nixpkgs.nixlore.dev>
In-Reply-To: <414240@nixpkgs.nixlore.dev>
References: <414240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414240/commits/ffa15070cd4f9863429c714eef985339344ec25d
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chart-doc-gen/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ch/chart-doc-gen/package.nix

diff --git a/pkgs/by-name/ch/chart-doc-gen/package.nix b/pkgs/by-name/ch/chart-doc-gen/package.nix
new file mode 100644
index 000000000000..852940852895
--- /dev/null
+++ b/pkgs/by-name/ch/chart-doc-gen/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "chart-doc-gen";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kubepack";
+    repo = "chart-doc-gen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iEI0W5806BvIpEwkI7TdApzqqRFQFfjRn7EI1c59N8U=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Helm Chart Documentation Generator";
+    homepage = "https://github.com/kubepack/chart-doc-gen";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tembleking ];
+    mainProgram = "chart-doc-gen";
+  };
+})
