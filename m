From: =?utf-8?q?Iv=C3=A1n_SZKIBA?= <szkiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xk6: init at 0.14.3
Date: Wed, 19 Feb 2025 17:18:17 +0000
Message-ID: <383434.patch.e84afc195e8c@nixpkgs.nixlore.dev>
In-Reply-To: <383434@nixpkgs.nixlore.dev>
References: <383434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383434/commits/e84afc195e8c9d7b46766ae556958e496f4ce813
X-GitHub-Login: szkiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xk6/package.nix | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/xk/xk6/package.nix

diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
new file mode 100644
index 000000000000..1cf7aa8f8c83
--- /dev/null
+++ b/pkgs/by-name/xk/xk6/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "xk6";
+  version = "0.14.3";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "xk6";
+    tag = "v${version}";
+    hash = "sha256-pxiZelbAEEtibNdpEuRplPFtJ61YicoiAnAs8oaX6IA=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/xk6" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Build k6 with extensions";
+    mainProgram = "xk6";
+    homepage = "https://k6.io/";
+    changelog = "https://github.com/grafana/xk6/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ szkiba ];
+  };
+}
