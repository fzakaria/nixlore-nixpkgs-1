From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-outdated: init at 0.4.1
Date: Thu, 22 May 2025 10:54:33 +0000
Message-ID: <409712.patch.359a33fc3220@nixpkgs.nixlore.dev>
In-Reply-To: <409712@nixpkgs.nixlore.dev>
References: <409712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409712/commits/359a33fc3220544db467340d456682a2a4657d41
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-outdated/package.nix | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-outdated/package.nix

diff --git a/pkgs/by-name/ku/kubectl-outdated/package.nix b/pkgs/by-name/ku/kubectl-outdated/package.nix
new file mode 100644
index 000000000000..0c67b38eca38
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-outdated/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-outdated";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "replicatedhq";
+    repo = "outdated";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-01rQAGSoAD/lMHSth4FvYXnvpW2zyXGQNKq70HQKPFU=";
+  };
+
+  vendorHash = "sha256-EbLIsOqg4uQB6ER/H05zaFC6sTxCPIQUZUhRgW1i9KQ=";
+
+  subPackages = [ "cmd/outdated" ];
+
+  postInstall = ''
+    mv $out/bin/outdated $out/bin/kubectl-outdated
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Find and report outdated images running in Kubernetes";
+    mainProgram = "kubectl-outdated";
+    homepage = "https://github.com/replicatedhq/outdated";
+    changelog = "https://github.com/replicatedhq/outdated/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.tboerger ];
+  };
+})
